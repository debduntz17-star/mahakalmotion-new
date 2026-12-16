set -e
D=${VERCEL_PROJECT_PRODUCTION_URL}
sed -i "s#__DOMAIN__#$D#g" index.html
test $(grep -c __DOMAIN__ index.html) -eq 0
printf 'User-agent: *\nAllow: /\n' > robots.txt
if [ -f "tag-$D.sh" ]; then sh "tag-$D.sh"; else echo "no tag for $D"; fi
rm -f tag-*.sh build.sh deploy.txt
echo BUILD-OK $D
