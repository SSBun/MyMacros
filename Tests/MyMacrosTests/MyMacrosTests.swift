import SwiftSyntaxMacros
import SwiftSyntaxMacrosTestSupport
import XCTest
import Observation

// Macro implementations build for the host, so the corresponding module is not available when cross-compiling. Cross-compiled tests may still make use of the macro itself in end-to-end tests.
#if canImport(MyMacrosMacros)
import MyMacrosMacros

let testMacros: [String: Macro.Type] = [
    "stringify": StringifyMacro.self,
    "getterMembers": GetterMembersMacro.self,
    "getter": GetterMacro.self,
    "deinitLog": DeinitLogMacro.self,
]
#endif

final class MyMacrosTests: XCTestCase {
    func testMacro() throws {
        #if canImport(MyMacrosMacros)
        assertMacroExpansion(
            """
            #stringify(a + b)
            """,
            expandedSource: """
            (a + b, "a + b")
            """,
            macros: testMacros
        )
        #else
        throw XCTSkip("macros are only supported when running tests for the host platform")
        #endif
    }

    func testMacroWithStringLiteral() throws {
        #if canImport(MyMacrosMacros)
        assertMacroExpansion(
            #"""
            #stringify("Hello, \(name)")
            """#,
            expandedSource: #"""
            ("Hello, \(name)", #""Hello, \(name)""#)
            """#,
            macros: testMacros
        )
        #else
        throw XCTSkip("macros are only supported when running tests for the host platform")
        #endif
    }
    
    func testGetterMembers() throws {
        #if canImport(MyMacrosMacros)
        assertMacroExpansion(
            #"""
            @deinitLog
            @getterMembers
            class Person {
                @observable("nickName")
                var name: String
                var weight: Double { 100 }
                var age: Int {
                    100
                }
            }
            """#,
            expandedSource: #"""
            struct Person {
                @observable
                @getter
                var name: String
            }
            """#,
            macros: testMacros
        )
        #else
        throw XCTSkip("macros are only supported when running tests for the host platform")
        #endif
    }
}
