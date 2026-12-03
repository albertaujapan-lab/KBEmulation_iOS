import Foundation

enum TestCatalog {
    /// Shared instructions for Test#01 through Test#31 (from test01-31.txt).
    static let cardOrderInstructions01To31 = """
    Please present cards in the below orders.

    1. Mifare 7B UID
    2. ACOS-RT V1.09 (Type B)
    3. Suica
    4. Topaz
    5. Innovatron
    6. SRIX512
    7. PicoPass 2K
    8. NXP ICode SLIX
    9. CTS
    """

    /// Shared instructions for Test#32 through Test#45 (from test32-45.txt).
    static let mifare7BUIDInstruction32To45 = "Please put Mifare 7B UID card on top of the reader."

    /// Shared instructions for Test#46 through Test#50 (from test46-52.txt).
    static let desfireCardInstruction46To50 = "Please put Desfire Card on top of the reader."

    /// Registry of all 52 implemented test cases keyed by 1-based test number.
    static let testsByNumber: [Int: TestCase] = [
        1: TestCase(
            id: 1,
            title: "Test_Case01",
            header: "Test_Case01\n===========\nHID_CCID\n\n",
            instructions: cardOrderInstructions01To31,
            expectedUID: "04 1E 65 EA A9 48 80 01 00 00 00 01 01 04 10 C3 0B 0E 05 2A 0A 3C 00 00 22 17 C5 38 87 0B 2E 34 0D 02 D0 AE 31 95 04 08 00 12 E0 C9 D7 A9 84 50 01 04 E0 F7 EB 82 0D "
        ),
        2: TestCase(
            id: 2,
            title: "Test_Case02",
            header: "Test_Case02\n===========\nCap_Off\n\n",
            instructions: cardOrderInstructions01To31,
            expectedUID: "04 1e 65 ea a9 48 80\n01 00 00 00\n01 01 04 10 c3 0b 0e 05\n2a 0a 3c 00\n00 22 17 c5\n38 87 0b 2e 34 0d 02 d0\nae 31 95 04 08 00 12 e0\nc9 d7 a9 84 50 01 04 e0\nf7 eb 82 0d\n"
        ),
        3: TestCase(
            id: 3,
            title: "Test_Case03",
            header: "Test_Case03\n===========\nReversed All (0x01) & iOS on-Screen Keyboard\n\n",
            instructions: cardOrderInstructions01To31,
            expectedUID: "80 48 A9 EA 65 1E 04\n00 00 00 01\n05 0E 0B C3 10 04 01 01\n00 3C 0A 2A\nC5 17 22 00\nD0 02 0D 34 2E 0B 87 38\nE0 12 00 08 04 95 31 AE\nE0 04 01 50 84 A9 D7 C9\n0D 82 EB F7\n"
        ),
        4: TestCase(
            id: 4,
            title: "Test_Case04",
            header: "Test_Case04\n===========\nOutput_Format1 (Decimal in Byte) & iOS onScreen Keyboard\n\n",
            instructions: cardOrderInstructions01To31,
            expectedUID: "004 030 101 234 169 072 128\n001 000 000 000\n001 001 004 016 195 011 014 005\n042 010 060 000\n000 034 023 197\n056 135 011 046 052 013 002 208\n174 049 149 004 008 000 018 224\n201 215 169 132 080 001 004 224\n247 235 130 013\n"
        ),
        5: TestCase(
            id: 5,
            title: "Test_Case05",
            header: "Test_Case05\n===========\nOutput_Format2 (Decimal Word)\n\n",
            instructions: cardOrderInstructions01To31,
            expectedUID: "1 1 5 9 3 2 2 9 8 4 3 3 5 4 8 8\n1 6 7 7 7 2 1 6\n7 2 3 4 3 5 3 9 0 5 2 9 0 8 0 3 7\n7 0 5 3 1 3 7 9 2\n2 2 3 4 3 0 9\n4 0 7 3 2 3 6 6 8 1 0 4 9 5 7 2 0 4 8\n1 2 5 5 1 9 7 7 4 8 1 0 0 4 9 1 3 3 7 6\n1 4 5 4 4 2 7 9 9 0 7 3 5 9 3 2 7 4 5 6\n4 1 5 9 4 0 6 6 0 5\n"
        ),
        6: TestCase(
            id: 6,
            title: "Test_Case06",
            header: "Test_Case06\n===========\nOutput_Format3 (6H-6H)\n\n",
            instructions: cardOrderInstructions01To31,
            expectedUID: "A9 48 80\n00 00 00\n0B 0E 05\n0A 3C 00\n22 17 C5\n0D 02 D0\n00 12 E0\n01 04 E0\nEB 82 0D\n"
        ),
        7: TestCase(
            id: 7,
            title: "Test_Case07",
            header: "Test_Case07\n===========\nOutput_Format4 (8H-8H)\n\n",
            instructions: cardOrderInstructions01To31,
            expectedUID: "EA A9 48 80\n01 00 00 00\nC3 0B 0E 05\n2A 0A 3C 00\n00 22 17 C5\n34 0D 02 D0\n08 00 12 E0\n50 01 04 E0\nF7 EB 82 0D\n"
        ),
        8: TestCase(
            id: 8,
            title: "Test_Case08",
            header: "Test_Case08\n===========\nOutput_Format5 (10H-10H)\n\n",
            instructions: cardOrderInstructions01To31,
            expectedUID: "65 EA A9 48 80\n00 01 00 00 00\n10 C3 0B 0E 05\n00 2A 0A 3C 00\n00 00 22 17 C5\n2E 34 0D 02 D0\n04 08 00 12 E0\n84 50 01 04 E0\n00 F7 EB 82 0D\n"
        ),
        9: TestCase(
            id: 9,
            title: "Test_Case09",
            header: "Test_Case09\n===========\nOutput_Format6 (14H-14H)\n\n",
            instructions: cardOrderInstructions01To31,
            expectedUID: "04 1E 65 EA A9 48 80\n00 00 00 01 00 00 00\n01 04 10 C3 0B 0E 05\n00 00 00 2A 0A 3C 00\n00 00 00 00 22 17 C5\n87 0B 2E 34 0D 02 D0\n31 95 04 08 00 12 E0\nD7 A9 84 50 01 04 E0\n00 00 00 F7 EB 82 0D\n"
        ),
        10: TestCase(
            id: 10,
            title: "Test_Case10",
            header: "Test_Case10\n===========\nOutput_Format7 (20H-20H)\n\n",
            instructions: cardOrderInstructions01To31,
            expectedUID: "00 00 00 04 1E 65 EA A9 48 80\n00 00 00 00 00 00 01 00 00 00\n00 00 01 01 04 10 C3 0B 0E 05\n00 00 00 00 00 00 2A 0A 3C 00\n00 00 00 00 00 00 00 22 17 C5\n00 00 38 87 0B 2E 34 0D 02 D0\n00 00 AE 31 95 04 08 00 12 E0\n00 00 C9 D7 A9 84 50 01 04 E0\n00 00 00 00 00 00 F7 EB 82 0D\n"
        ),
        11: TestCase(
            id: 11,
            title: "Test_Case11",
            header: "Test_Case11\n===========\nOutput_Format8 (6H-8D)\n\n",
            instructions: cardOrderInstructions01To31,
            expectedUID: "1 1 0 9 4 1 4 4\n0 0 0 0 0 0 0 0\n0 0 7 2 4 4 8 5\n0 0 6 7 0 7 2 0\n0 2 2 3 4 3 0 9\n0 0 8 5 2 6 8 8\n0 0 0 0 4 8 3 2\n0 0 0 6 6 7 8 4\n1 5 4 3 4 2 5 3\n"
        ),
        12: TestCase(
            id: 12,
            title: "Test_Case12",
            header: "Test_Case12\n===========\nOutput_Format9 (6H-10D)\n\n",
            instructions: cardOrderInstructions01To31,
            expectedUID: "0 0 1 1 0 9 4 1 4 4\n0 0 0 0 0 0 0 0 0 0\n0 0 0 0 7 2 4 4 8 5\n0 0 0 0 6 7 0 7 2 0\n0 0 0 2 2 3 4 3 0 9\n0 0 0 0 8 5 2 6 8 8\n0 0 0 0 0 0 4 8 3 2\n0 0 0 0 0 6 6 7 8 4\n0 0 1 5 4 3 4 2 5 3\n"
        ),
        13: TestCase(
            id: 13,
            title: "Test_Case13",
            header: "Test_Case13\n===========\nOutput_Format10 (8H-10D)\n\n",
            instructions: cardOrderInstructions01To31,
            expectedUID: "3 9 3 6 9 6 2 6 8 8\n0 0 1 6 7 7 7 2 1 6\n3 2 7 2 2 8 1 6 0 5\n0 7 0 5 3 1 3 7 9 2\n0 0 0 2 2 3 4 3 0 9\n0 8 7 3 2 6 7 9 2 0\n0 1 3 4 2 2 2 5 6 0\n1 3 4 2 2 4 4 0 6 4\n4 1 5 9 4 0 6 6 0 5\n"
        ),
        14: TestCase(
            id: 14,
            title: "Test_Case14",
            header: "Test_Case14\n===========\nOutput_Format11 (10H-14D)\n\n",
            instructions: cardOrderInstructions01To31,
            expectedUID: "0 0 4 3 7 7 2 8 6 5 9 5 8 4\n0 0 0 0 0 0 1 6 7 7 7 2 1 6\n0 0 0 7 1 9 9 1 7 5 8 3 4 1\n0 0 0 0 0 7 0 5 3 1 3 7 9 2\n0 0 0 0 0 0 0 2 2 3 4 3 0 9\n0 0 1 9 8 4 4 1 7 6 3 5 3 6\n0 0 0 1 7 3 1 4 0 9 1 7 4 4\n0 0 5 6 8 2 7 7 9 2 7 1 3 6\n0 0 0 0 4 1 5 9 4 0 6 6 0 5\n"
        ),
        15: TestCase(
            id: 15,
            title: "Test_Case15",
            header: "Test_Case15\n===========\nOutput_Format12 (2H4H-8D)\n\n",
            instructions: cardOrderInstructions01To31,
            expectedUID: "1 6 9 1 8 5 6 0\n0 0 0 0 0 0 0 0\n0 1 1 0 3 5 8 9\n0 1 0 1 5 3 6 0\n0 3 4 0 6 0 8 5\n0 1 3 0 0 7 2 0\n0 0 0 0 4 8 3 2\n0 0 1 0 1 2 4 8\n2 3 5 3 3 2 9 3\n"
        ),
        16: TestCase(
            id: 16,
            title: "Test_Case16",
            header: "Test_Case16\n===========\nOutput_Format13 (14H-17D)\n\n",
            instructions: cardOrderInstructions01To31,
            expectedUID: "0 1 1 5 9 3 2 2 9 8 4 3 3 5 4 8 8\n0 0 0 0 0 0 0 0 0 1 6 7 7 7 2 1 6\n0 0 2 8 5 9 4 5 0 1 4 9 8 0 1 0 1\n0 0 0 0 0 0 0 0 7 0 5 3 1 3 7 9 2\n0 0 0 0 0 0 0 0 0 0 2 2 3 4 3 0 9\n3 8 0 1 1 4 1 4 9 2 5 6 0 7 6 3 2\n1 3 9 5 6 1 1 8 4 0 5 4 5 2 5 1 2\n6 0 7 0 3 5 0 5 7 3 5 8 1 2 3 2 0\n0 0 0 0 0 0 0 4 1 5 9 4 0 6 6 0 5\n"
        ),
        17: TestCase(
            id: 17,
            title: "Test_Case17",
            header: "Test_Case17\n===========\nOutput_Format14 (14H-17D Removing Leading 0s)\n\n",
            instructions: cardOrderInstructions01To31,
            expectedUID: "1 1 5 9 3 2 2 9 8 4 3 3 5 4 8 8\n1 6 7 7 7 2 1 6\n2 8 5 9 4 5 0 1 4 9 8 0 1 0 1\n7 0 5 3 1 3 7 9 2\n2 2 3 4 3 0 9\n3 8 0 1 1 4 1 4 9 2 5 6 0 7 6 3 2\n1 3 9 5 6 1 1 8 4 0 5 4 5 2 5 1 2\n6 0 7 0 3 5 0 5 7 3 5 8 1 2 3 2 0\n4 1 5 9 4 0 6 6 0 5\n"
        ),
        18: TestCase(
            id: 18,
            title: "Test_Case18",
            header: "Test_Case18\n===========\nCharacter_Test1\n\n",
            instructions: cardOrderInstructions01To31,
            expectedUID: "-041E65EAA94880\n-01000000\n-01010410C30B0E05\n-2A0A3C00\n-002217C5\n-38870B2E340D02D0\n-AE319504080012E0\n-C9D7A984500104E0\n-F7EB820D\n"
        ),
        19: TestCase(
            id: 19,
            title: "Test_Case19",
            header: "Test_Case19\n===========\nCharacter_Test2\n\n",
            instructions: cardOrderInstructions01To31,
            expectedUID: "-04;1E;65;EA;A9;48;80\n-01;00;00;00\n-01;01;04;10;C3;0B;0E;05\n-2A;0A;3C;00\n-00;22;17;C5\n-38;87;0B;2E;34;0D;02;D0\n-AE;31;95;04;08;00;12;E0\n-C9;D7;A9;84;50;01;04;E0\n-F7;EB;82;0D\n"
        ),
        20: TestCase(
            id: 20,
            title: "Test_Case20",
            header: "Test_Case20\n===========\nCharacter_Test3\n\n",
            instructions: cardOrderInstructions01To31,
            expectedUID: ",0401E0650EA0A9048080 ,01000000000 ,010010040100C300B00E005 ,2A00A03C000 ,000220170C5 ,3808700B02E03400D0020D0 ,AE0310950040080000120E0 ,C90D70A90840500010040E0 ,F70EB08200D "
        ),
        21: TestCase(
            id: 21,
            title: "Test_Case21",
            header: "Test_Case21\n===========\nCharacter_Test4\n\n",
            instructions: cardOrderInstructions01To31,
            expectedUID: "\n04 1E 65 EA A9 48 80\t\n01 00 00 00\t\n01 01 04 10 C3 0B 0E 05\t\n2A 0A 3C 00\t\n00 22 17 C5\t\n38 87 0B 2E 34 0D 02 D0\t\nAE 31 95 04 08 00 12 E0\t\nC9 D7 A9 84 50 01 04 E0\t\nF7 EB 82 0D\t"
        ),
        22: TestCase(
            id: 22,
            title: "Test_Case22",
            header: "Test_Case22\n===========\nCharacter_Test5\n\n",
            instructions: cardOrderInstructions01To31,
            expectedUID: "04 1E 65 EA A9 48 80-01 00 00 00-01 01 04 10 C3 0B 0E 05-2A 0A 3C 00-00 22 17 C5-38 87 0B 2E 34 0D 02 D0-AE 31 95 04 08 00 12 E0-C9 D7 A9 84 50 01 04 E0-F7 EB 82 0D-"
        ),
        23: TestCase(
            id: 23,
            title: "Test_Case23",
            header: "Test_Case23\n===========\nCharacter_Test6\n\n",
            instructions: cardOrderInstructions01To31,
            expectedUID: "04 1E 65 EA A9 48 801 00 00 001 01 04 10 C3 0B 0E 02A 0A 3C 000 22 17 C38 87 0B 2E 34 0D 02 DAE 31 95 04 08 00 12 EC9 D7 A9 84 50 01 04 EF7 EB 82 0"
        ),
        24: TestCase(
            id: 24,
            title: "Test_Case24",
            header: "Test_Case24\n===========\nCharacter_Test7\n\n",
            instructions: cardOrderInstructions01To31,
            expectedUID: "04,1E,65,EA,A9,48,80;01,00,00,00;01,01,04,10,C3,0B,0E,05;2A,0A,3C,00;00,22,17,C5;38,87,0B,2E,34,0D,02,D0;AE,31,95,04,08,00,12,E0;C9,D7,A9,84,50,01,04,E0;F7,EB,82,0D;"
        ),
        25: TestCase(
            id: 25,
            title: "Test_Case25",
            header: "Test_Case25\n===========\nCharacter_Test8\n\n",
            instructions: cardOrderInstructions01To31,
            expectedUID: "04-1E-65-EA-A9-48-80,01-00-00-00,01-01-04-10-C3-0B-0E-05,2A-0A-3C-00,00-22-17-C5,38-87-0B-2E-34-0D-02-D0,AE-31-95-04-08-00-12-E0,C9-D7-A9-84-50-01-04-E0,F7-EB-82-0D,"
        ),
        26: TestCase(
            id: 26,
            title: "Test_Case26",
            header: "Test_Case26\n===========\nCharacter_Test9\n\n",
            instructions: cardOrderInstructions01To31,
            expectedUID: "04-1E-65-EA-A9-48-80\n01-00-00-00\n01-01-04-10-C3-0B-0E-05\n2A-0A-3C-00\n00-22-17-C5\n38-87-0B-2E-34-0D-02-D0\nAE-31-95-04-08-00-12-E0\nC9-D7-A9-84-50-01-04-E0\nF7-EB-82-0D\n"
        ),
        27: TestCase(
            id: 27,
            title: "Test_Case27",
            header: "Test_Case27\n===========\nCharacter_Test10\n\n",
            instructions: cardOrderInstructions01To31,
            expectedUID: ";04\n1E\n65\nEA\nA9\n48\n80;01\n00\n00\n00;01\n01\n04\n10\nC3\n0B\n0E\n05;2A\n0A\n3C\n00;00\n22\n17\nC5;38\n87\n0B\n2E\n34\n0D\n02\nD0;AE\n31\n95\n04\n08\n00\n12\nE0;C9\nD7\nA9\n84\n50\n01\n04\nE0;F7\nEB\n82\n0D"
        ),
        28: TestCase(
            id: 28,
            title: "Test_Case28",
            header: "Test_Case28\n===========\n4-Byte UID\n\n",
            instructions: cardOrderInstructions01To31,
            expectedUID: "01 00 00 00\n2A 0A 3C 00\n00 22 17 C5\nF7 EB 82 0D\n"
        ),
        29: TestCase(
            id: 29,
            title: "Test_Case29",
            header: "Test_Case29\n===========\nReverse All (0x06)\n\n",
            instructions: cardOrderInstructions01To31,
            expectedUID: "80 48 A9 EA 65 1E 04\n00 00 00 01\n05 0E 0B C3 10 04 01 01\n00 3C 0A 2A\nC5 17 22 00\nD0 02 0D 34 2E 0B 87 38\nE0 12 00 08 04 95 31 AE\nE0 04 01 50 84 A9 D7 C9\n0D 82 EB F7\n"
        ),
        30: TestCase(
            id: 30,
            title: "Test_Case30",
            header: "Test_Case30\n===========\nReversed All except 15693 & Caps Sync\n\n",
            instructions: cardOrderInstructions01To31,
            expectedUID: "80 48 a9 ea 65 1e 04\n00 00 00 01\n05 0e 0b c3 10 04 01 01\n00 3c 0a 2a\nc5 17 22 00\nd0 02 0d 34 2e 0b 87 38\nae 31 95 04 08 00 12 e0\nc9 d7 a9 84 50 01 04 e0\n0d 82 eb f7\n"
        ),
        31: TestCase(
            id: 31,
            title: "Test_Case31",
            header: "Test_Case31\n===========\nReversed 15693 Only & Caps Sync\n\n",
            instructions: cardOrderInstructions01To31,
            expectedUID: "04 1E 65 EA A9 48 80\n01 00 00 00\n01 01 04 10 C3 0B 0E 05\n2A 0A 3C 00\n00 22 17 C5\n38 87 0B 2E 34 0D 02 D0\nE0 12 00 08 04 95 31 AE\nE0 04 01 50 84 A9 D7 C9\nF7 EB 82 0D\n"
        ),
        32: TestCase(
            id: 32,
            title: "Test_Case32",
            header: "Test_Case32\n===========\nCustomized Characters Test#001 - !@ #$ %^\n\n",
            instructions: mifare7BUIDInstruction32To45,
            expectedUID: "!@04#$1E#$65#$EA#$A9#$48#$80%^"
        ),
        33: TestCase(
            id: 33,
            title: "Test_Case33",
            header: "Test_Case33\n===========\nCustomized Characters Test#002 -  &* () _+\n\n",
            instructions: mifare7BUIDInstruction32To45,
            expectedUID: "&*04()1E()65()EA()A9()48()80_+"
        ),
        34: TestCase(
            id: 34,
            title: "Test_Case34",
            header: "Test_Case34\n===========\nCustomized Characters Test#003 - {} || :\"\n\n",
            instructions: mifare7BUIDInstruction32To45,
            expectedUID: "{}04||1E||65||EA||A9||48||80:\""
        ),
        35: TestCase(
            id: 35,
            title: "Test_Case35",
            header: "Test_Case35\n===========\nCustomized Characters Test#004 - ~< >? <SPACE>-\n\n",
            instructions: mifare7BUIDInstruction32To45,
            expectedUID: "~<04>?1E>?65>?EA>?A9>?48>?80 -"
        ),
        36: TestCase(
            id: 36,
            title: "Test_Case36",
            header: "Test_Case36\n===========\nCustomized Characters Test#005 - aB cD eF\n\n",
            instructions: mifare7BUIDInstruction32To45,
            expectedUID: "aB04cD1ecD65cDeacDa9cD48cD80eF"
        ),
        37: TestCase(
            id: 37,
            title: "Test_Case37",
            header: "Test_Case37\n===========\nCustomized Characters Test#006 - gH iJ kL\n\n",
            instructions: mifare7BUIDInstruction32To45,
            expectedUID: "gH04iJ1eiJ65iJeaiJa9iJ48iJ80kL"
        ),
        38: TestCase(
            id: 38,
            title: "Test_Case38",
            header: "Test_Case38\n===========\nCustomized Characters Test#007 - Mn Op Qr\n\n",
            instructions: mifare7BUIDInstruction32To45,
            expectedUID: "Mn04Op1eOp65OpeaOpa9Op48Op80Qr"
        ),
        39: TestCase(
            id: 39,
            title: "Test_Case39",
            header: "Test_Case39\n===========\nCustomized Characters Test#008 - St Uv Wx\n\n",
            instructions: mifare7BUIDInstruction32To45,
            expectedUID: "St04Uv1eUv65UveaUva9Uv48Uv80Wx"
        ),
        40: TestCase(
            id: 40,
            title: "Test_Case40",
            header: "Test_Case40\n===========\nCustomized Characters Test#009 - Yz 12 34\n\n",
            instructions: mifare7BUIDInstruction32To45,
            expectedUID: "Yz04121e126512ea12a91248128034"
        ),
        41: TestCase(
            id: 41,
            title: "Test_Case41",
            header: "Test_Case41\n===========\nCustomized Characters Test#010 - 56 78 90\n\n",
            instructions: mifare7BUIDInstruction32To45,
            expectedUID: "5604781e786578ea78a97848788090"
        ),
        42: TestCase(
            id: 42,
            title: "Test_Case42",
            header: "Test_Case42\n===========\nCustomized Characters Test#011 - [] \\ ;'\n\n",
            instructions: mifare7BUIDInstruction32To45,
            expectedUID: #"[]04\\1e\\65\\ea\\a9\\48\\80;'"#
        ),
        43: TestCase(
            id: 43,
            title: "Test_Case43",
            header: "Test_Case43\n===========\nCustomized Characters Test#012 - `, ./ <CAP>a\n\n",
            instructions: mifare7BUIDInstruction32To45,
            expectedUID: "`,04./1e./65./ea./a9./48./80A"
        ),
        44: TestCase(
            id: 44,
            title: "Test_Case44",
            header: "Test_Case44\n===========\nCustomized Characters Test#013 - \\t- <SPACE><SPACE> \\t\\n\n\n",
            instructions: mifare7BUIDInstruction32To45,
            expectedUID: "\t-04  1e  65  ea  a9  48  80\t\n"
        ),
        45: TestCase(
            id: 45,
            title: "Test_Case45",
            header: "Test_Case45\n===========\nCustomized Characters Test#014 - <SPACE><DEL> <DEL><SPACE> <DEL><DEL>\\t\\n\n\n",
            instructions: mifare7BUIDInstruction32To45,
            expectedUID: "0 1 6 e a 4 "
        ),
        46: TestCase(
            id: 46,
            title: "Test_Case46",
            header: "Test_Case46\n===========\nDesfire RW1 Test\n\n",
            instructions: desfireCardInstruction46To50,
            expectedUID: "9000\nqwertyuiopasdfghjklzxcvbnm\nAa\n!@#$%^&*()_+[]{}\\|;:'\",<.>/?`~-=\n0102030405060708090a\n010 009 008 007 006 005 004 003 002 001!!\n00217304205466536202\n\t01@02@03@04@05@06@07@08@09@0a@0b@0c@0d@0e@0f@10@90@00#$%^&*()\n-_=+[{]}0102030405060708090A0B0C0D0E0F10\n\\||;:\"00000000000000010Ab\n"
        ),
        47: TestCase(
            id: 47,
            title: "Test_Case47",
            header: "Test_Case47\n===========\nDesfire RW2 Test\n\n",
            instructions: desfireCardInstruction46To50,
            expectedUID: "\"0A\t09\t08\t07\t06\t05\t04\t03\t02\t01~,<.>\n01_02_03_04_05_06_07_08_09_0A_0B_0C_0D_0E_0F_10g\n !\"#$%&'()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ[\\]^_`abcdefghijklmnopqrstuvwxyz{|}~~\n~~}|{zyxwvutsrqponmlkjihgfedcba`_^]\\[ZYXWVUTSRQPONMLKJIHGFEDCBA@?>=<;:9876543210/.-,+*)('&%$#\"! -90-00\n"
        ),
        48: TestCase(
            id: 48,
            title: "Test_Case48",
            header: "Test_Case48\n===========\nDesfire RW3 Test\n\n",
            instructions: desfireCardInstruction46To50,
            expectedUID: "abcdefghijkl20$21$22$23ABCDEFGHIJKL\nmnopqrstuvwxyz1220\\21\\22\\23MNOPQRSTUVWXYZ!@\n34567890\t -=[20 21 22 23#$%^&*()\t _+{\n`,./20212223\"~<>?"
        ),
        49: TestCase(
            id: 49,
            title: "Test_Case49",
            header: "Test_Case49\n===========\nDesfire Offset Test\n\n",
            instructions: desfireCardInstruction46To50,
            expectedUID: "0102030405060708090A0B0C0D0E0F101112131415161718191A1B1C1D1E1F202122232425262728292A2B2C2D2E2F303132333435363738393A3B3C3D3E3F404142434445464748494A4B4C4D4E4F505152535455565758595A5B5C5D5E5F606162636465666768696A6B6C6D6E6F707172737475767778797A7B7C7D7E7F808182838485868788898A8B8C8D8E8F909192939495969798999A9B9C9D9E9FA0A1A2A3A4A5A6A7A8A9AAABACADAEAFB0B1B2B3B4B5B6B7B8B9BABBBCBDBEBFC0C1C2C3C4C5C6C7C8C9CACBCCCDCECFD0D1D2D3D4D5D6D7D8D9DADBDCDDDEDFE0E1E2E3E4E5E6E7E8E9EAEBECEDEEEFF0F1F2F3F4F5F6F7F8F9FAFBFCFDFE9000\nABACADAEAFB0B1B2B3B4B5B6B7B8B9BABBBCBDBEBFC0C1C2C3C4C5C6C7C8C9CACBCCCDCECFD0D1D2D3D4D5D6D7D8D9DADBDCDDDEDFE0E1E2E3E4E5E6E7E8E9EAEBECEDEEEFF0F1F2F3F4F5F6F7F8F9FAFBFCFDFE9000\n565758595A5B5C5D5E5F606162636465666768696A6B6C6D6E6F707172737475767778797A7B7C7D7E7F808182838485868788898A8B8C8D8E8F909192939495969798999A9B9C9D9E9FA0A1A2A3A4A5A6A7A8A9AAABACADAEAFB0B1B2B3B4B5B6B7B8B9BABBBCBDBEBFC0C1C2C3C4C5C6C7C8C9CACBCCCDCECFD0D1D2D3D4D5D6D7D8D9DADBDCDDDEDFE0E1E2E3E4E5E6E7E8E9EAEBECEDEEEFF0F1F2F3F4F5F6F7F8F9FAFBFCFDFE9000\nFE9000\nabacadaeafb0b1b2b3b4\n180 179 178 177 176 175 174 173 172 171\n171 172 173 174 175 176 177 178 179 180\n"
        ),
        50: TestCase(
            id: 50,
            title: "Test_Case50",
            header: "Test_Case50\n===========\nDesfire DDDD Test\n\n",
            instructions: desfireCardInstruction46To50,
            expectedUID: "255 255 128 000 000 000 000 000 000 001\n9223372036854775809\n18446744073709551615\n\n"
        ),
        51: TestCase(
            id: 51,
            title: "Test_Case51",
            header: "Test_Case51\n===========\nSuica Script Test\n\n",
            instructions: "Please put Suica Card (Pattern use) on top of the reader.",
            expectedUID: "c003009000\nC003009000\n000144000003192\n192003001100001\nc0\n03\n00\n90\n00\n92\n01\n00\n96\n02\n00\n00\n97\n14\n14\n01\n01\n01\n03\n10\ncf\n0b\n01\n04\n10\n0b\n4b\n42\n84\n85\nd0\nff\n00\n03\n90\n00\n00 90 00 03 c0\n"
        ),
        52: TestCase(
            id: 52,
            title: "Test_Case52",
            header: "Test_Case52\n===========\nSLIX2 Script Test\n\n",
            instructions: "Please put SLIX2 on top of the reader.",
            expectedUID: "55 AA 55 AA 00 01 02 03 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 11 11 11 11 22 22 22 22 33 33 33 33 44 44 44 44 55 55 55 55 66 66 66 66 77 77 77 77 88 88 88 88 0A 0B 0C 0D 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 55 AA 55 AA\naa 55 aa 55 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 0d 0c 0b 0a 88 88 88 88 77 77 77 77 66 66 66 66 55 55 55 55 44 44 44 44 33 33 33 33 22 22 22 22 11 11 11 11 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 03 02 01 00 aa 55 aa 55 90 00\n55 aa 55 aa 00 01 02 03 00 00\n00 00 03 02 01 00 aa 55 aa 55\n"
        )
    ]

    static func testCase(for number: Int) -> TestCase? {
        testsByNumber[number]
    }
}
