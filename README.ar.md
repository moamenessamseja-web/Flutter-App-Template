# قالب تطبيقات Flutter

[English](README.md) · قالب لتطبيقات Flutter/Android جديدة، يُبنى بالكامل عبر CI — بدون أي SDK محلي.
كل ما هو قابل لإعادة الاستخدام (سير البناء، قواعد الوكلاء، المهارات، السكربتات) يعيش في البوابة: [Flutter-Android-Build](https://github.com/moamenessamseja-web/Flutter-Android-Build).

## ماذا تحصل عليه
- تطبيق مصغّر بطبقات: `lib/domain` و`lib/data` و`lib/ui`، وجدول نصوص عربي/إنجليزي، واتجاه RTL افتراضيًا، واختبارات.
- سير `Build APK` على كل pull request عبر البوابة: تحليل + اختبارات + APK إصدار في Artifacts الخاصة بالتشغيل.
- تنسيق Ops اختياري ويمكن لمالك التطبيق إضافته لاحقًا؛ هذا القالب لا يضم `.ops/` أو سير Ops إلزاميًا.
- `tool/rename_app.sh` (ضبط الهوية وإزالة ذاكرة البداية الخاصة بالقالب مرة واحدة)، و`tool/ci_android.sh` (اسم المشغّل والميزات الأصلية الاختيارية)، و`docs/RECIPES.md` (إصدارات إضافات مُجرّبة).

## تطبيق جديد في ست خطوات (متصفح الهاتف، وضع سطح المكتب)
1. **Use this template** → أنشئ المستودع.
2. اختر الهوية قبل أي Build أو تثبيت: شغّل `bash tool/rename_app.sh <package_name> "<اسم المشغّل>" [--org com.example]` من Termux/مقعد يدعم bash، أو شغّل `Initialize App` على فرع feature إذا كان المقعد HTTP-only. المساران يشغّلان السكربت نفسه، ولا ينشئان `.ops/` ولا يمسحانه أو يعيدان كتابته. بعد التهيئة تُرفض تغييرات package/applicationId ما لم يُمرر خيار السكربت الصريح `--allow-application-id-change`؛ لا يُنصح بتغيير الهوية بعد تثبيت APK. في مسار HTTP-only، لا تفتح PR ولا تبدأ Build قبل نجاح تشغيل `Initialize App` وإعادة قراءة HEAD للفرع.
3. أعطِ الوكيل الفكرة. سيقرأ `AGENTS.md` و`LANGUAGE_POLICY.md` (الملفات الموجّهة للإنسان تُكتب بالعربية).
4. يعمل الوكيل على فرع feature ويفتح PR. بطاقات Ops وبوابة Ops اختياريتان وليستا شرطًا لهذا القالب.
5. يشغّل CI سير `Build APK` (ويتضمن فحص المنهج على PR) و`Script check`، وهما مستقلان عن Ops.
6. صفحة التشغيل → **Artifacts → android-apk** → فك الضغط → تثبيت. الـapplicationId يثبت بعد أول تثبيت.

## قواعد تهمّك
- `android/` غير committed: يولّده CI ثم يخصّصه `tool/ci_android.sh` بحقن مُتحقَّق منه وقابل للتكرار.
- يتبع `build-apk.yml` نسخة القالب في البوابة (فحص drift بايت ببايت). Ops اختيارية ولا يتضمن هذا القالب سير Ops أو نظام مقاعد.
- الملفات الموجّهة للإنسان بالعربية (`LANGUAGE_POLICY.md`)؛ و`README.md` يبقى النسخة الإنجليزية الرسمية.

الرخصة: MIT (`LICENSE`).

## توقيع النسخ

لكل تطبيق جديد، مرة واحدة: `GH_TOKEN=... python3 tools/copy_signing_secrets.py moamenessamseja-web/manager-assistant-ready moamenessamseja-web/<اسم-التطبيق>` من مستودع البوابة (أو اطلبها من الوكيل). بصمة المفتاح الدائم مثبّتة بالفعل في `tool/signer_sha256.txt`، فكل نسخة جديدة تتثبّت فوق القديمة بشرط عدم تغيير معرّف التطبيق ولا اسم ملف `build-apk.yml`.
