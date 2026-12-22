# Genshin Paisitioning App 설치 패키지

## 설치
1. Releases에서 `Genshin-Paisitioning-Setup-1.0.1.zip`을 내려받고 압축을 풉니다.
2. `Genshin-Paisitioning-Setup-1.0.1.exe`를 실행합니다.
3. 설치가 완료되면 앱을 실행하거나 맵스의 앱 연결 버튼을 누릅니다.

설치기는 현재 Windows 사용자의 `%LOCALAPPDATA%\genshin-paisitioning` 폴더를 자동 생성하고 앱 EXE, cvAutoTrack DLL, 캐시, 설정을 설치합니다. 설치 과정에는 추가 다운로드나 관리자 권한이 필요하지 않습니다. 앱 자체의 자동 업데이트는 설정에 따라 실행될 수 있습니다.

기존 설치를 업데이트할 때에는 실행 중인 파이지셔닝을 먼저 종료해 주세요. 기존 `config.json`은 `config.pre-1.0.1.bak.json`으로 백업한 뒤 첨부 패키지의 설정으로 교체합니다. 캐시는 기존 파일을 보존합니다. 시작 메뉴 실행 바로가기와 `genshin-paisitioning://launch` 연결을 등록합니다. Windows 설정의 설치된 앱에서 제거할 수 있으며 설정과 캐시는 남겨 둡니다.

## 포함된 앱
사용자가 새로 제공한 `genshin-paisitioning.zip`의 EXE·DLL·설정·캐시를 포함합니다. 내부 `genshin-paisitioning` 폴더의 내용을 설치 경로에 바로 배치합니다. 첨부된 설정은 수정하지 않았습니다. 설치기 버전은 1.0.1이며 앱 버전과 별개입니다.

원본: https://github.com/Haytsir/Genshin-Paisitioning-App/releases/tag/v1.2.2

## 검증
NSIS로 Windows 실행 파일을 빌드하고, 완성된 EXE에서 파일을 다시 추출해 원본 패키지와 대조했습니다. 설정의 JSON 구문도 검증했습니다. Windows에서 실제 설치·앱 실행 검증은 아직 수행하지 않았습니다.

## 설치기 재빌드
NSIS 3.08 이상과 Python 3이 필요합니다.

1. `setup.nsi` 옆 `payload` 폴더에 배포 파일의 EXE에서 추출한 앱 파일을 배치합니다. `payload`에는 앱 EXE, config.json, cvAutoTrack/, cache/가 있어야 합니다.
2. `dist` 폴더를 생성합니다.
3. `makensis setup.nsi`를 실행합니다.

`setup.nsi`는 이 저장소에서 확인할 수 있습니다. 동봉 앱과 라이브러리의 권리는 각 원저작자에게 있습니다.
