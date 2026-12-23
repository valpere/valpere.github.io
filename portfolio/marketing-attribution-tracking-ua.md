---
layout: portfolio-item
title: "marketing-attribution-tracking — Наскрізна аналітика та атрибуція (Google Ads, GA4, GTM, Ringostat у KeyCRM)"
permalink: /portfolio/marketing-attribution-tracking/
image: /portfolio/assets/images/marketing-attribution-tracking/hero-0900x0675.png
lang: uk
lang_alt: /portfolio/marketing-attribution-tracking/
---

## Огляд

Рекламні кабінети Google Ads та Meta показують одні конверсії, а в CRM реальні замовлення не сходяться: дублюються події, губляться UTM-мітки та gclid під час дзвінків або переходу між сторінками, а автостратегії оптимізуються вхолосту.

Що налаштовую під ключ:

1. Коректне відстеження в GTM та GA4: аудит тегів, Enhanced Ecommerce (перегляд товару, кошик, початок оформлення, покупка з точною сумою та валютою), прибирання дублів подій.
2. Enhanced Conversions і Consent Mode v2: передача хешованих контактних даних для точного матчингу в Google Ads без втрати атрибуції на iOS і блокувальниках.
3. Зв'язка сайту та колтрекінгу з CRM: фіксація gclid, fbclid, client_id та UTM при заявці з сайту й дзвінку (Ringostat, Binotel) та передача в KeyCRM або SalesDrive.
4. Офлайн-конверсії назад у рекламу: автоматичний бекенд-міст, який відправляє в Google Ads і Meta Conversion API лише підтверджені та оплачені замовлення з CRM.

Результат: Google Ads і Meta бачать реальний дохід із кожної кампанії, а не фантомні кліки.

---

## Цільова аудиторія (ICP)

Інтернет-магазини, сервісні компанії та PPC-агенції, у яких конверсії в GA4/Google Ads розходяться з реальними продажами в CRM або губиться джерело дзвінків і заявок.

---

## Пакети (орієнтир)

- *Analytics & Tracking Audit (1–2 дні / 3500–5000 UAH):* аудит GTM, GA4, Enhanced Conversions, Consent Mode, пошук дублів конверсій і втрат UTM/gclid.
- *Full Attribution Pipeline (3–5 днів / 8000–16000 UAH):* налаштування передачі `gclid`/`fbclid`/UTM через форми й колтрекінг (Ringostat/Binotel) у KeyCRM/SalesDrive + зворотна передача офлайн-конверсій у Google Ads / Meta CAPI.

## Типові симптоми («біль клієнта»)

- У Google Ads 50 конверсій, у CRM реально 18 угод — частина подій спрацьовує двічі або на відкриття сторінки подяки без оплати.
- Клієнт зайшов із реклами, походив по 4 сторінках, зателефонував — і в CRM прийшов без джерела («Прямий перехід»).
- Офлайн-замовлення, підтверджені менеджером по телефону, ніколи не потрапляють назад у Google Ads для навчання PMax/Search.

## Детальний інженерний чекліст робіт

1. **GTM та GA4:** аудит `dataLayer`, подій `view_item`, `add_to_cart`, `begin_checkout`, `purchase`, дедуплікація `transaction_id`, перевірка валюти й вартості.
2. **Cookie / Storage атрибуція:** збереження `gclid`, `gbraid`, `wbraid`, `fbclid`, `utm_*`, `_ga` client_id у first-party cookie / localStorage на всьому шляху користувача.
3. **Колтрекінг і форми:** підтягування прихованих полів у форми замовлення та мапінг сесій Ringostat / Binotel у поля угоди KeyCRM / SalesDrive.
4. **Серверний міст офлайн-конверсій:** webhook із CRM при зміні статусу на «Оплачено / Виконано» → дедуплікація → відправка в Google Ads Offline Conversion Import API та Meta Conversions API.

## Таблиця «До → Після»

| Показник | До налаштування | Після впровадження |
| :--- | :--- | :--- |
| Розбіжність GA4 vs CRM | 30–60% (дублі, втрачені дзвінки) | Менше 5% (дедуплікація за ID угоди) |
| Атрибуція дзвінків і форм | Немає `gclid` або губиться при переході | 100% збереження UTM/click ID у CRM |
| Навчання Google Ads / Meta | По кліках і фейкових заявках | По реальних підтверджених оплатах |

## Архітектурна схема

![Архітектурна схема](/portfolio/assets/images/marketing-attribution-tracking/marketing-attribution-tracking-flow-uk-1-706x774.png)

## Артефакти для клієнта (Deliverables)

1. Налаштований контейнер GTM + перевірений `dataLayer` та звіт у Tag Assistant / GA4 DebugView.
2. Скрипт/мікросервіс збору параметрів і зворотного експорту офлайн-конверсій із CRM.
3. Таблиця тестування сценаріїв (форма, швидке замовлення, кошик, дзвінок, повернення).

## Типові реальні знахідки (знеособлені патерни)

- Подія `purchase` висить на завантаженні сторінки `/thank-you/`, і кожне оновлення вкладки клієнтом малює в Google Ads нову покупку на ту саму суму.
- Вебхук CRM тригериться на створення ліда, але не передає фактичний чек після редагування замовлення менеджером.

## Стек

`Google Ads` · `Google Analytics 4` · `Google Tag Manager` · `Enhanced Conversions` · `Consent Mode v2` · `Ringostat` · `KeyCRM` · `SalesDrive` · `Meta CAPI` · `Go` · `Python`
