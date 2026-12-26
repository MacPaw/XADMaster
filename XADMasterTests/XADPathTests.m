#import <XCTest/XCTest.h>
#import <XADMaster/XADPath.h>

@interface XADPathTests : XCTestCase
@end

@implementation XADPathTests

- (void)testCanonicalPathComponentsNormalizesMixedDotAndDotDot {
    XADPath *path1 = [XADPath separatedPathWithString:@"a/./b/../c"];
    XCTAssertEqualObjects([path1 canonicalPathComponentsWithEncodingName:@"utf-8"], ([NSArray arrayWithObjects:@"a", @"c", nil]));

    XADPath *path2 = [XADPath separatedPathWithString:@"./src/../README.txt"];
    XCTAssertEqualObjects([path2 canonicalPathComponentsWithEncodingName:@"utf-8"], ([NSArray arrayWithObjects:@"README.txt", nil]));

    XADPath *path3 = [XADPath separatedPathWithString:@"./../up.txt"];
    XCTAssertEqualObjects([path3 canonicalPathComponentsWithEncodingName:@"utf-8"], ([NSArray arrayWithObjects:@"..", @"up.txt", nil]));
}

- (void)testCanonicalPathComponentsHandlesSingleKindPlainAndEmptyPaths {
    XADPath *onlyDotDot = [XADPath separatedPathWithString:@"src/../README.txt"];
    XCTAssertEqualObjects([onlyDotDot canonicalPathComponentsWithEncodingName:@"utf-8"], ([NSArray arrayWithObjects:@"README.txt", nil]));

    XADPath *onlyDot = [XADPath separatedPathWithString:@"./README.txt"];
    XCTAssertEqualObjects([onlyDot canonicalPathComponentsWithEncodingName:@"utf-8"], ([NSArray arrayWithObjects:@"README.txt", nil]));

    XADPath *plain = [XADPath separatedPathWithString:@"a/b/c"];
    XCTAssertEqualObjects([plain canonicalPathComponentsWithEncodingName:@"utf-8"], ([NSArray arrayWithObjects:@"a", @"b", @"c", nil]));

    XADPath *empty = [XADPath emptyPath];
    XCTAssertEqualObjects([empty canonicalPathComponentsWithEncodingName:@"utf-8"], [NSArray array]);
}

- (void)testSanitizedPathStringNormalizesMixedDotAndDotDot {
    XADPath *path1 = [XADPath separatedPathWithString:@"./src/../README.txt"];
    XCTAssertEqualObjects([path1 sanitizedPathStringWithEncodingName:@"utf-8"], @"README.txt");

    XADPath *path2 = [XADPath separatedPathWithString:@"a/./b/../c"];
    XCTAssertEqualObjects([path2 sanitizedPathStringWithEncodingName:@"utf-8"], @"a/c");

    XADPath *path3 = [XADPath separatedPathWithString:@"./../up.txt"];
    XCTAssertEqualObjects([path3 sanitizedPathStringWithEncodingName:@"utf-8"], @"__Parent__/up.txt");
}

- (void)testIsCanonicallyEqualForMixedDotAndDotDot {
    XADPath *mixed = [XADPath separatedPathWithString:@"a/./b/../c"];
    XADPath *canonical = [XADPath separatedPathWithString:@"a/c"];
    XCTAssertTrue([mixed isCanonicallyEqual:canonical encodingName:@"utf-8"]);
}

@end
