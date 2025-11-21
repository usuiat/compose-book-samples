#!/bin/bash

# すべてのプロジェクトのビルドを確認するスクリプト

# 色の定義
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# カウンター
SUCCESS_COUNT=0
FAILED_COUNT=0
TOTAL_COUNT=0

echo "========================================="
echo "すべてのプロジェクトのビルドを開始"
echo "開始時刻: $(date)"
echo "========================================="
echo ""

# プロジェクトをビルドする関数
# 使用例: build_project "Ch1_Sec1_1_HelloCompose" "assembleDebug"
# 使用例: build_project "Ch8_ComposeTest" "assembleDebug testDebugUnitTest"
build_project() {
    local project=$1
    local gradle_tasks=$2

    TOTAL_COUNT=$((TOTAL_COUNT + 1))
    echo -e "${YELLOW}[$TOTAL_COUNT] $project: ビルド中...${NC}"

    if (cd "$project" && ./gradlew $gradle_tasks --quiet); then
        echo -e "${GREEN}[$TOTAL_COUNT] $project: ✓ 成功${NC}"
        SUCCESS_COUNT=$((SUCCESS_COUNT + 1))
    else
        echo -e "${RED}[$TOTAL_COUNT] $project: ✗ 失敗${NC}"
        FAILED_COUNT=$((FAILED_COUNT + 1))
        return 1
    fi
    echo ""
}

# ========================================
# 各プロジェクトのビルド
# ========================================

build_project "Ch1_Sec1_1_HelloCompose" "assembleDebug"
build_project "Ch1_Sec1_2_HelloView" "assembleDebug"
build_project "Ch1_Sec2_DataBinding" "assembleDebug"
build_project "Ch1_Sec3_1_ListView" "assembleDebug"
build_project "Ch1_Sec3_2_ListCompose" "assembleDebug"
build_project "Ch1_Sec4_SwitchCompose" "assembleDebug"
build_project "Ch2_Sec2_HelloCompose" "assembleDebug"
build_project "Ch2_Sec3_1_TextSamples" "assembleDebug"
build_project "Ch2_Sec3_2_ImageSamples" "assembleDebug"
build_project "Ch2_Sec4_ModifierSamples" "assembleDebug"
build_project "Ch2_Sec5_LayoutSamples" "assembleDebug"
build_project "Ch2_Sec6_InteractiveUiSamples" "assembleDebug"
build_project "Ch2_Sec7_StructuredUiSample" "assembleDebug"
build_project "Ch2_Sec8_PreviewSamples" "assembleDebug"
build_project "Ch3_KotlinUsageSample" "assembleDebug"
build_project "Ch4_PracticalUiExample" "assembleDebug"
build_project "Ch5_ComposeMechanismSample" "assembleDebug"
build_project "Ch6_DesignPattern" "assembleDebug"
build_project "Ch7_Performance" "assembleDebug"
build_project "Ch8_ComposeTest" "assembleDebug testDebugUnitTest updateDebugScreenshotTest validateDebugScreenshotTest"

# ========================================
# 結果サマリー
# ========================================

echo ""
echo "========================================="
echo "ビルド結果サマリー"
echo "終了時刻: $(date)"
echo "========================================="
echo ""
echo "総プロジェクト数: $TOTAL_COUNT"
echo -e "${GREEN}成功: $SUCCESS_COUNT${NC}"
echo -e "${RED}失敗: $FAILED_COUNT${NC}"
echo ""

# 終了コード
if [ $FAILED_COUNT -gt 0 ]; then
    exit 1
else
    exit 0
fi
