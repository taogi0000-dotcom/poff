#!/bin/bash
# POFF · 아이패드용 고정 주소 만들기 (맥북에서 한 번만)
# 와이파이가 끊겼다 다시 붙어도, 공유기가 재시작돼도 주소가 그대로예요.
clear
echo "=================================================="
echo "  POFF 고정 주소 설정"
echo "  맥 비밀번호를 물어보면 입력하세요 (화면에 안 보여도 정상)"
echo "=================================================="
sudo scutil --set LocalHostName poff || { echo "✗ 실패했어요. 비밀번호를 확인하고 다시 실행해 주세요."; read -n1 -s -r -p "아무 키나 누르면 닫혀요"; exit 1; }
sudo dscacheutil -flushcache 2>/dev/null; sudo killall -HUP mDNSResponder 2>/dev/null
NOW=$(scutil --get LocalHostName)
echo ""
echo "✓ 완료!  아이패드 고정 주소:"
echo ""
echo "      http://$NOW.local:8080"
echo ""
echo "아이패드 사파리에서 위 주소를 열고"
echo "공유 버튼 → 홈 화면에 추가 → 이름 POFF  (예전 아이콘은 삭제)"
echo "※ 2_POFF_시작 창이 켜져 있어야 열려요."
read -n1 -s -r -p "아무 키나 누르면 닫혀요"
