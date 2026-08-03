# lchome

`lchserver.com`에서 운영하는 개인 포트폴리오 사이트입니다.

## 구조

```text
site/           정적 웹 콘텐츠
deploy/         Caddy 운영 설정
scripts/        배포 스크립트
```

## 배포

```bash
./scripts/deploy.sh
```

배포 스크립트는 사이트 파일을 `/srv/www/lchserver.com`으로 복사하고,
Caddy 설정을 검증한 뒤 서비스를 중단하지 않고 reload합니다.

## 서비스

- https://lchserver.com
- https://www.lchserver.com

