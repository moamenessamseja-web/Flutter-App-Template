# خطة تنفيذ اختيارية Ops وتهيئة آمنة ولغة التطبيق

> **للعاملين الوكلاء:** نفّذوا الخطة مهمةً مهمةً باستخدام TDD وبوابة Flutter CI. كل خطوة عليها مربع اختيار لتتبع التقدم.

**الهدف:** جعل Ops مسارًا اختياريًا آمنًا، وتوضيح بدء التطبيقات، وإضافة تغيير لغة عربي/إنجليزي محفوظ في قالب Flutter.

**الهندسة:** المستودع المركزي يقدّم تعليمات ومسار `init_ops.py` اختياريًا؛ القالب لا يسلّم أي بطاقات Ops عيّنة، ويشترط وسمًا صريحًا لتشغيل بوابة Ops. يحلّ `AppLanguage` غير المتغيّر و`LanguageController` المعتمد على `KeyValueStorage` محلّ الحالة العامة، وتُبنى النصوص والاتجاه من `MaterialApp.locale` مع تخزين SharedPreferences.

**التقنيات:** Flutter 3.47.9، Dart، Flutter Localizations، `shared_preferences` بإصدار مثبت في `pubspec.lock`، GitHub Actions، Python/Bash للاختبارات المساعدة.

**المواصفات:** `docs/superpowers/specs/2026-12-14-template-ops-language.md`.

## القيود العامة

- لا عمل أو commit على `main`، ولا دمج دون إذن المالك.

- المسار العادي لا يحتاج `.ops/` أو بطاقة؛ CI يبقى حَكَم التحليل والاختبارات وAPK.

- بوابة Ops في PR اختيارية عبر `Ops-Task: T-xx`، والـLEDGER يُحدّث للـPR المختار فقط أو يدويًا.

- الهوية تُضبط قبل أول تثبيت؛ إعادة التهيئة لا تمسح ذاكرة التطبيق ولا بيانات Ops.

- التخزين يكتب التفضيل قبل نشر التغيير إلى الواجهة؛ فشل الكتابة لا يغيّر لغة الجلسة.

- كل نص واجهة له قيمة عربية وإنجليزية، والاتجاه يتبع اللغة؛ لا تغيير للغة الجهاز أو تطبيق آخر.

- لا أسرار أو PATs في الملفات أو سجلات الاختبارات أو commits.

## نقاط المراجعة

1. إعادة تنفيذ `rename_app.sh` بعد إنشاء `.ops` أو ذاكرة تطبيق: يجب ألا تُحذف ملفات المستخدم؛ اختبر كلاهما.

1. تهيئة التطبيق على فرع feature قبل إنشاء brief: تُزال ذاكرة القالب الموسومة فقط مرة واحدة مع الاحتفاظ بملف HTTP-only.

1. PR عادي بلا وسم Ops: يجب أن يعمل `Ops` workflow بحالة تخطي لا فشل؛ PR معلّم بلا بطاقة يجب أن يفشل في البوابة.

1. قيمة لغة مخزنة غير معروفة أو فشل تخزين: العودة إلى العربية الافتراضية أو إبقاء اللغة السابقة برسالة خطأ، لا عرض نجاح كاذب.

1. اختيار الإنجليزية ثم إعادة إنشاء controller من التخزين نفسه: تبقى النصوص LTR والإنجليزية بعد إعادة التشغيل؛ إعادة الاختيار إلى العربية تعيد RTL.

---

### المهمة 1: بوابة وتهيئة Ops اختيارية في Flutter-Android-Build

**الملفات:** `.agent/README.md`, `.agent/RUN.md`, `.agent/HTTP_ONLY.md`, `.agent/TARGET_REPO_AGENTS.md`, `.agent/templates/ops.yml` (إنشاء), `.skills/agent-orchestration/SKILL.md`, `.skills/agent-orchestration/scripts/init_ops.py`, `fixtures/ops/run_tests.sh`, `README.md`, `docs/ORCHESTRATION.md`, `docs/BACKLOG.md`, `docs/STATUS.md`.

**الواجهات:** `init_ops.py --repo . --project "Name"` يضيف ملفات `.ops/` وقالب `.github/workflows/ops.yml` عند عدم وجودهما، ولا يستبدل الموجود. يفعّل القالب gate فقط لجسم PR يحوي `Ops-Task: T-xx`، وledger بعد دمج PR معلّم، مع `workflow_dispatch` للاستعادة اليدوية.

- [x] **الخطوة 1: اختبارات حمراء لمسار opt-in** — أضف فحوصًا إلى `fixtures/ops/run_tests.sh` تثبت أن `init_ops.py` ينشئ workflow الاختياري ولا يستبدل workflow موجودًا. أضف فحصًا نصيًا لعقد التشغيل: غياب `Ops-Task` يتخطى gate، وledger مشروط بـPR مدموج ومعلّم أو dispatch يدوي.

- [x] **الخطوة 2: شغّل الاختبارات لتأكيد الفشل المتوقع** — `bash fixtures/ops/run_tests.sh`؛ المتوقع إخفاق فحوص workflow الجديدة قبل التعديل.

- [x] **الخطوة 3: أضف caller template الاختياري وحدّث `init_ops.py`** — احتفظ بالبوابة المركزية الحالية؛ اجعل الاستدعاء عند الطلب، واكتب الملف فقط إذا لم يكن موجودًا. وضّح في README والمهارة أن single-agent هو الوضع الافتراضي.

- [x] **الخطوة 4: حدّث مسار الوكيل الجديد** — وثّق اختيار اسم التطبيق/الحزمة، brief المالك دون إعادة صياغة، قراءة `engineer-in-charge` ثم المهارات المطابقة، تهيئة `.agent/`، العمل على `agent/<short-task>`، فتح PR، وانتظار CI. اشرح اختياريّة Ops ومسار HTTP-only.

- [x] **الخطوة 5: شغّل فحوص Ops** — `bash fixtures/ops/run_tests.sh`؛ المتوقع جميع الاختبارات خضراء.

- [x] **الخطوة 6: دوّن القرار التشغيلي** — صحّح BACKLOG/STATUS وأبقِ دليل ORCHESTRATION مرجعًا متقدمًا لا شرطًا.

### المهمة 2: إزالة طابور القالب وخطر التهيئة المتكررة في Flutter-App-Template

**الملفات:** `AGENTS.md`, `README.md`, `README.ar.md`, `.agent/HTTP_ONLY.md`, `.github/workflows/ops.yml`, `.github/workflows/initialize-app.yml`, `tool/rename_app.sh`, `tool/ci_android_selftest.sh`, ملفات ذاكرة `.agent/` الخاصة بالقالب، حذف `.ops/` من القالب.

**الواجهات:** `rename_app.sh <package_name> "<Launcher label>" [--org <id>] [--allow-application-id-change]`. افتراضيًا لا ينشئ `.ops/` ولا يعدّلها. يعيد ضبط ذاكرة القالب الموسومة فقط عندما يكون اسم الحزمة الأصلي `app_template`، ويحافظ على `.agent/HTTP_ONLY.md`، ثم يزيل علامة القالب؛ إعادة التشغيل تحافظ على ذاكرة التطبيق. تغيير package name/org بعد التهيئة يتطلب الخيار الصريح.

- [x] **الخطوة 1: اكتب اختبارات تهيئة فاشلة** في `tool/ci_android_selftest.sh`: Ops غير موجودة تظل غير موجودة؛ ملفات Ops مخصصة تبقى كما هي بعد الهوية وإعادة تشغيلها؛ ملفات ذاكرة القالب الموسومة تُزال مرة واحدة مع بقاء HTTP-only؛ ذاكرة التطبيق المنشأة بعد ذلك تبقى في إعادة التشغيل؛ تغيير الهوية دون الخيار الصريح يفشل قبل أي تعديل.

- [ ] **الخطوة 2: شغّل `bash tool/ci_android_selftest.sh` لتأكيد الفشل المتوقع** في الحالات التي يخرقها السكربت الحالي.

- [x] **الخطوة 3: أضف ملفات الذاكرة اللازمة للقالب نفسه** باستخدام قوالب البوابة، مع علامة `.agent/.template-memory`، وحدّث `AGENTS.md` ليفصل single-agent عن Ops الاختياري.

- [x] **الخطوة 4: اجعل السكربت غير هدّام** — احذف المسح الافتراضي لـ`.ops/`، احمِ معرّف التطبيق بعد التهيئة، ونفّذ إزالة ذاكرة القالب مرة واحدة فقط عند علامة القالب؛ حدّث `initialize-app.yml` ورسالة commit لتطابق السلوك.

- [x] **الخطوة 5: أزل بطاقات القالب T-01…T-05 وملفات الخطة/الدفتر المولّدة من شجرة القالب** — لا يُورّث تطبيق جديد READY ولا T-02. يبقى إنشاء هذه الملفات صريحًا عبر `init_ops.py`.

- [x] **الخطوة 6: شغّل `bash tool/ci_android_selftest.sh` وتحقق من كل حالات الحفظ والتكرار.**

- [x] **الخطوة 7: حدّث README بالعربية والإنجليزية ودليل HTTP-only** بحيث يشرح إنشاء التطبيق، إعداد brief والذاكرة، فرع الميزة، PR، أن CI الأساسي لا يعتمد على Ops.

### المهمة 3: حالة لغة فعلية محفوظة في القالب

**الملفات:** `lib/domain/language.dart`, `lib/data/language_controller.dart` (إنشاء), `lib/data/shared_preferences_storage.dart` (إنشاء), `lib/app.dart`, `lib/main.dart`, `lib/ui/strings.dart`, `test/language_test.dart` (إنشاء), `test/language_controller_test.dart` (إنشاء), `test/strings_test.dart`, `test/widget_test.dart`, `pubspec.yaml`, `pubspec.lock`, `.github/workflows/lockfile.yml` (إنشاء)، `docs/RECIPES.md`, `LANGUAGE_POLICY.md`.

**الواجهات:** `enum AppLanguage { arabic, english }` مع getter `code` و`static AppLanguage fromCode(String? code, {AppLanguage fallback = AppLanguage.arabic})`. `LanguageController({required KeyValueStorage storage, AppLanguage initialLanguage = AppLanguage.arabic})` يوفّر `AppLanguage get language`, `Future<void> load()` و`Future<void> setLanguage(AppLanguage language)`. تحفظ `setLanguage` المفتاح `app.language` أولًا ثم تحدّث الحالة وتُعلم المستمعين. النصوص عبر `S.of(context)`/Localizations، لا globals.

- [ ] **الخطوة 1: اختبر domain قبل التطبيق** — أضف اختبارات pure Dart للقيم `ar`/`en`، الكود غير المدعوم، والـfallback. شغّل `python3 $GW/.skills/engineer-in-charge/scripts/pure_dart_tests.py .` لإثبات الفشل المتوقع.

- [ ] **الخطوة 2: اختبر controller وواجهة اللغة أولًا** — أضف اختبارات تخزين قراءة/كتابة، عدم تحديث الحالة عند فشل الكتابة، تبديل النصوص والاتجاه فورًا، واستعادة الإنجليزية بعد إنشاء controller جديد من التخزين نفسه. شغّل اختبارات Flutter على CI بعد توفر التنفيذ.

- [x] **الخطوة 3: نفّذ enum وcontroller والتخزين** — أبقِ `AppLanguage` مستقلًا عن Flutter؛ اعتمد `KeyValueStorage` وواجهة `ChangeNotifier` في طبقة التطبيق؛ أضف `SharedPreferencesStorage` بإصدار مباشر ثابت `2.5.6`.

- [x] **الخطوة 4: استبدل النصوص العامة بتوطين تابع لـLocale** — نفّذ delegate لـ`S` يستند إلى `Localizations`؛ اربط `MaterialApp.locale` بالمتحكم؛ حمّل التفضيل قبل `runApp`؛ أضف اختيارًا عربيًا/إنجليزيًا واضحًا برسالة خطأ عند فشل الحفظ.

- [x] **الخطوة 5: حدّث `pubspec.lock` من GitHub Actions** — أضف caller لـworkflow القفل المثبت على Flutter `3.47.9` وgateway `v1.1.1`؛ شغّله على فرع الميزة قبل PR، ثم أعد قراءة SHA.

- [x] **الخطوة 6: شغّل اختبارات Dart/Flutter كاملة في CI** — PR القالب #21 شغّل التحليل والاختبارات وبناء APK ورفع الـartifact بنجاح على SHA `886cbd9a0bae5a9b633775781b6a0f640c498fe4`؛ لا ادعاء بتحقق جهاز.

### المهمة 4: سياسة اللغة في البوابة لأي تطبيق Flutter/Android

**الملفات:** `LANGUAGE_POLICY.md`, `.agent/README.md`, `.agent/RUN.md`, `.agent/HTTP_ONLY.md`, `.agent/TARGET_REPO_AGENTS.md`, `.skills/flutter-ci-engineering/SKILL.md`, `.skills/design/DESIGN.md`, `.skills/engineer-in-charge/SKILL.md`, `.skills/engineer-in-charge/references/agent-folder.md`.

- [x] **الخطوة 1: وثّق عقد اللغة** — اختيار المستخدم داخل التطبيق مصدر حقيقة محفوظ؛ `Locale` يحدّث النصوص والاتجاه؛ fallback معروف؛ لا خلط لترجمات ناقصة؛ لا تغيير لغة الجهاز أو تطبيق آخر.

- [x] **الخطوة 2: أضف طريقة الوكيل العامة** — أي تطبيق ذي خيار لغة يستخدم واجهته وإعداداته الرسمية؛ Facebook وMANUS مثالان على تغيير إعداد التطبيق نفسه؛ إعداد Android لكل تطبيق بديل على الأجهزة والتطبيقات المدعومة، لا تعميم على كل التطبيقات.

- [ ] **الخطوة 3: اربط القواعد باختبارات القبول والتسليم** — تبديل حيّ، حفظ واستعادة، Locale غير مدعوم، RTL/LTR، خطوط كبيرة ونصوص طويلة، وفصل تحقق CI عن التحقق على جهاز المالك.

### المهمة 5: تحقق منفصل، تحديث الذاكرة، وPRs

- [ ] شغّل `bash tool/ci_android_selftest.sh`, `bash fixtures/ops/run_tests.sh`, و`python3 $GW/.skills/engineer-in-charge/scripts/pure_dart_tests.py .` وسجّل الخرج الفعلي.

- [x] تحقق من YAML، تماثل قالب workflow الاختياري بين البوابة والقالب، نظافة diff، عدم وجود PATs، وحماية T-02 من READY في مولّد Ops.

- [x] افتح PR مستقلًا لكل مستودع بعد دفع الفرع بمصادقة GitHub المهيأة. قارن `head_sha` مع SHA الذي بنى CI؛ اقرأ فشل Drift الفعلي وأصلح مقارنة فرع القالب قبل اعتماد النتيجة الخضراء.

- [x] حدّث ذاكرة `Flutter-App-Template` في commit هذا العمل. البوابة المركزية تبقى بلا ذاكرة تطبيق؛ حدّث `docs/STATUS.md` و`docs/BACKLOG.md` بدل اختراع حالة تطبيق فيها.

- [x] لا تدمج PRs ولا تدّعِ تجربة على جهاز المالك. صِف مستوى التحقق ورابط كل PR والـbuild وما بقي غير متحقق.

## سجل التنفيذ الفعلي — 2026-12-15/16

- الفروع وPRs المفتوحة: القالب [PR #21](https://github.com/moamenessamseja-web/Flutter-App-Template/pull/21)؛ البوابة [PR #35](https://github.com/moamenessamseja-web/Flutter-Android-Build/pull/35). نجح CI للقالب على SHA `886cbd9a0bae5a9b633775781b6a0f640c498fe4` وللبوابة على SHA `74a842f599d4904f41b4fabb85034219e55a411e`؛ كلا الـPRs بلا دمج.
- الفحوص المحلية: self-test القالب **42/42** وfixture suite البوابة **46/46**؛ فحوص Dart bracket/YAML و`git diff --check` نجحت. لم يُشغّل `pure_dart_tests.py` محليًا؛ لا يوجد Flutter/Dart SDK محلي.
- Lockfile workflow [49460724219](https://github.com/moamenessamseja-web/Flutter-App-Template/actions/runs/49460724219) نجح على source SHA `c3b311bb65de6876f70b9812f77fe6593dba0502` وأنشأ commit البوت `35b61346fd2add704051fac7d8f25a9848ae65de`.
- تشغيل RED السابق [49457327989](https://github.com/moamenessamseja-web/Flutter-App-Template/actions/runs/49457327989) على `9256b90c7638d7bcb796a841f0a05eb56214002b` كشف عدم تفاعلية `AppLanguage.code` كما كان متوقعًا؛ ليس تحققًا أخضر ولا نتيجة للكود الجديد.
- PR القالب: جميع checks الثلاثة خضراء، بينها Build APK/analyze/tests/artifact في [run 49738633451](https://github.com/moamenessamseja-web/Flutter-App-Template/actions/runs/49738633451) وScript check [49738632799](https://github.com/moamenessamseja-web/Flutter-App-Template/actions/runs/49738632799). PR البوابة: 9/9 checks خضراء، بينها Drift [49739254504](https://github.com/moamenessamseja-web/Flutter-Android-Build/actions/runs/49739254504)، Ops self-test [49739254517](https://github.com/moamenessamseja-web/Flutter-Android-Build/actions/runs/49739254517)، وSmoke [49739254613](https://github.com/moamenessamseja-web/Flutter-Android-Build/actions/runs/49739254613).
- وُجد أن Drift يقارن فرع البوابة بـtemplate `main` بدل فرع الميزة المناظر، ثم كشف التشغيل التالي افتراض وجود `.ops/seats.json` في القالب رغم حذف ملفات Ops الافتراضية عمدًا. عولج السببان، وأصبح Drift أخضر على SHA البوابة أعلاه.
- المتبقي: التحقق من Actions على `head_sha` الناتج عن تحديث الحالة التوثيقي الحالي. لا تُكرر suites المحلية ما دام الكود لم يتغير؛ لا دمج ولا تحقق على جهاز المالك.
