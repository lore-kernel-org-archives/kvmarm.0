Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.69.44
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796384120;
	b=Wr276+aBOvNG2twMGMeqFooL2eKb3Xj2xEzUJTnOQbkfwSZUEDlTOEcwoy4dzoXikpie
	 jUTJ+XJy5iiYbXO2fRYEN8vc5c6wLYL8juDTiU7ey0jH8+nTiHSPldA4hart7ZP1S81/V
	 9YboruLIvZCwALZHtcyO/bIVzHd4QypcRRM4owBdaY9Tf+mA4dy0pyZe2kE9sVXR/3bDL
	 2Z/vzV/WTGsUD6OWUC2HQrzPBpl4Y0R5p9E5/KKy9wQzF65awwsyO5+21IUlkOO3ANZwl
	 A9oI76lvCQGFf1k/Q2+Mr3vX5KumnXO9gGurtHPbSmEGNpOCwlEDR/U7ivz8Q7gJRhg==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384120;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 Authentication-Results-Original:x-ms-traffictypediagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:x-checkrecipientrouted:
	 nodisclaimer:X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam-Untrusted:
	 X-Microsoft-Antispam-Message-Info-Original:
	 X-Forefront-Antispam-Report-Untrusted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-EOPAttributedMessage:
	 X-MS-Exchange-Transport-CrossTenantHeadersStripped:
	 X-MS-PublicTrafficType:X-MS-Office365-Filtering-Correlation-Id-Prvs:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=CJSeHq3h0U3F1gdmXEbdxAHdFr0fdpFmGUkuN56xZgI=;
	b=jme0+nF8LHltk+eBLu15soBuaqVYqFm05w82J1RsDpcweG+3vf8VqQaij/M4VlbAHgBy
	 LMwmOaLC5NcCHKYsf0By7TnJMeRIip3bmsbulpqhcqt9rBhvzEE6WfB2IcQ+1EFpHujDk
	 /AVR6nC1QSIIfqhCxTnTDNwLdZIX55kyFx1TPwxhS7cYNbyWLzG5QQPvaojOmhFqUZJFg
	 DXBG7Iky0OS2POqYLb917kD8AkbJcpbMUt2Kvj9AZvCgx3qbJ146etTdqenSpa9rMYO4G
	 s8s6gPsKNuNBNPRtJmY8JskuoYBy5G65+rNxzJKdi0QnGIirltlINcE995uYHjq5Ucg==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=cUZ4gTW1;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=cUZ4gTW1;
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.69.44
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010044.outbound.protection.outlook.com [52.101.69.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF159606A322;
	Fri,  4 Dec 2026 11:35:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF159606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=cUZ4gTW1;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=cUZ4gTW1
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=D/RbdF1KekMPrldf8nbhrTfFEA+GDrdxveC8aU/xQDPc5+AfLQi9bljR5Q6/9jNvEAAZo6dXSTH/cmkZGZDqtxsQsVkuG/aYBqpqutm+n8VzjFtIf1rRGhvVLcbVmi3M3ty+S6KKupwCmExYT3Wv+dWdiFNolPH2c9ks0qCsWC1x51HCQZlhWGWt5iMF9w0iLBOzxij85OajBsiP8FU+cq55MCoXQ4+GjD33eNiIM2g47cqdcBhJ2Jt4CK6/OkhLyPL5UgBLdbFPFwMrONdN5yLyidHE4N/0QnkVrltc8MtCDDGGjvemGswNAqj9NCWZ3sW7CMnRRxFhjm7uxcLB/Q==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CJSeHq3h0U3F1gdmXEbdxAHdFr0fdpFmGUkuN56xZgI=;
 b=ekvG8UJ4lY34qYNNCB9NQo30V9NQYlQKnyYOjNVD6xAxe131hxBCwHp1u0REfPfEq+lV5TL89iuWz/8jcjACpA8NkUurs4pzC64SzcgSCY7rq/G5wLHyCMNutkIHvta1IEScQ02lmUoxWlagD6bBgfJNee1L7+CY91IzRnWBWbh0MaTdo7i6Vk5cdhE7GSXSgcviD4kXfR8FNMIisHhWiDlGHjZ2ymYaMGimk5OVdW4DlBD9l8tXz+Aldpa0DciwapYs3giYXK9S9rdYjcakxHjhq92kiLprBr6iGVod6Q4pVtdJm81J3IbgzKItyohTw9hM0714xctfuhjjCmv4Pg==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=kernel.org smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CJSeHq3h0U3F1gdmXEbdxAHdFr0fdpFmGUkuN56xZgI=;
 b=cUZ4gTW12tniS7Jz17Bz2BAv4jcgMpBT8XJ1dkYOS8EEwjJPjKYGBgfBtw3v275g/YcOrYQ2IrzpSZ+G0zFUJ3+aPoh1aKDjoXzARpFiErlf+W2/fopNdFQgHUtbsPpjFIUyRYEl3UNTOzJqObxAJboUNjg0bv6Q0K2auYZxSBs=
Received: from PR3PR09CA0028.eurprd09.prod.outlook.com (2603:10a6:102:b7::33)
 by AS2PR08MB9617.eurprd08.prod.outlook.com (2603:10a6:20b:60a::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 11:35:12 +0000
Received: from ZR1PEPF0000E45F.eurprd04.prod.outlook.com
 (2603:10a6:102:b7:cafe::2f) by PR3PR09CA0028.outlook.office365.com
 (2603:10a6:102:b7::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 11:35:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 ZR1PEPF0000E45F.mail.protection.outlook.com (10.167.241.55) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 4 Dec 2026 11:35:11 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ietCCHmzzu5Z8bf6hOh81xkGo+UN3UFeUsSKw0GWW2Wnb94XpTsM5tFUwpIE9p6IEfsrKukGyb93rUegDYCBNuQUrSO1Dh8riKxESdTtKD/id07Xq6bGAT4zov7HgW5z8mieMXLVMs24qE2yn2nqk7DGu1VDml423V/C77Q/DbaJ48p0ikq8lhJttDtSNuaANtRrWjWkO1IGSItcy4wt0eWyjlwfIUgyTZkoU2LlCvIQfVEhuQG1s3zb2+cDo3HJazof9TKHTRxCf/co04GkG5HSFEsgaJF1jSO075VvvrNkiCguWIsf4/9N7FyF27gVnUSM8uYupQVGSElKT7xWgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CJSeHq3h0U3F1gdmXEbdxAHdFr0fdpFmGUkuN56xZgI=;
 b=vkfItFzEwFsNqGB+jKxO87l3ssqXvg1+6Omd/ZzFLg16OnGTlfwbEmWB582SJIfEW6dXlnlYblkf/tqaiJClsp/JBGUc2spZ1oeArPj4el3w6FLQGRu0olglY+qjE3ad03dCFmXdLiNC8myQyTW4AuSfpW4tizO1l3Vruodk0pIUk/5D0tjHf4liy13r/VKRjDG7s0b9P3gsYYyscU+TZbWBvIFxbieJKO98Scjtv5rIRUiJ417ISHwrVYlCKXnTJIEo9Xk4xi5tSDBf4d7fmYvhsm5RtJ9kY7m+cgQ/jsmiSOm3jKuUug8uUlIvJGT/eNGUm0YvEo9hynOReP0KPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CJSeHq3h0U3F1gdmXEbdxAHdFr0fdpFmGUkuN56xZgI=;
 b=cUZ4gTW12tniS7Jz17Bz2BAv4jcgMpBT8XJ1dkYOS8EEwjJPjKYGBgfBtw3v275g/YcOrYQ2IrzpSZ+G0zFUJ3+aPoh1aKDjoXzARpFiErlf+W2/fopNdFQgHUtbsPpjFIUyRYEl3UNTOzJqObxAJboUNjg0bv6Q0K2auYZxSBs=
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com (2603:10a6:20b:605::22)
 by AS2PR08MB9643.eurprd08.prod.outlook.com (2603:10a6:20b:608::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 11:34:37 +0000
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155]) by AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 11:34:37 +0000
From: Justin He <Justin.He@arm.com>
To: Marc Zyngier <maz@kernel.org>
CC: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
	"kvmarm@lists.linux.dev" <kvmarm@lists.linux.dev>, "kvm@vger.kernel.org"
	<kvm@vger.kernel.org>, Oliver Upton <oupton@kernel.org>, nd <nd@arm.com>
Subject: RE: [PATCH v4 4/4] KVM: arm64: nv: Allow the L1 VNCR page in
 cacheable PFNMAP memory
Thread-Topic: [PATCH v4 4/4] KVM: arm64: nv: Allow the L1 VNCR page in
 cacheable PFNMAP memory
Thread-Index: AQHdgxVFLMgGE7q+ukeMzFGm7RxdH7dLKU2AgADzKBCAAJCkAIAAEZOw
Date: Fri, 4 Dec 2026 11:34:36 +0000
Message-ID:
 <AS2PR08MB9786C24D66FE66C1F5CEF850F74A2@AS2PR08MB9786.eurprd08.prod.outlook.com>
References: <20261203105805.165749-1-justin.he@arm.com>
	<20261203105805.165749-5-justin.he@arm.com>
	<sashiko-outbox-247659@kernel.org>
	<AS2PR08MB97869313823395285097E872F74A2@AS2PR08MB9786.eurprd08.prod.outlook.com>
 <86zeulwdgn.wl-maz@kernel.org>
In-Reply-To: <86zeulwdgn.wl-maz@kernel.org>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic:
	AS2PR08MB9786:EE_|AS2PR08MB9643:EE_|ZR1PEPF0000E45F:EE_|AS2PR08MB9617:EE_
X-MS-Office365-Filtering-Correlation-Id: 4f465fd2-adae-4caf-bcb8-08df51faa860
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|38070700021|56012099006|261021121427099003|261102123227099003|261026140227099003|261022105027099003|261028144727099003|10067099003|18002099003|22082099003|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info-Original:
 eu0AUMJZndhTR/pPp/2rZEXruD3eJaaKjUEf6FTyviAmZxKJXosijecklDJ3CA2I1wqCsXnAwpdTSBUSioaQV7qLqifepLKXg7ZvxL5P+nO8bax7b7Yyimn1VP8HBNZsRaz7s6NqyxgRtA+9SwqNuEfPOUxjBxzJH92HzCo+CVwn6GVaPfPff2T59ijsk4LcnkyycrNm/Xec3EmVHSNpMGvNHa3CrgciElFdA8ID4GCyJdNXV+VoGE/090YWPITntufY3rnm+0CXleSQpmDY+g9oH9iTZAa89BDIOyRAYiZ0lqNLjMwUPd0esqb0Twr/+vwoFvCbUPfKdCRyUCdzIPufdSDywioh+F1+roB3EPyVUiovYcT5TxlKV2MzJ7jenonQUZY/xXgLd9UmISC8S+OEAsMcSqKBtH3230vkRUfB8a9dueRc1eJ/4gfN4WH8l+/ATQM9NogWXjNpedksFCDxbNOH05G3u0/BkHNspBCOVIA+6EImsIlfZk5l721q583QlOjeNQnNuASia0jvMDtbhBEr/+G0WHvQK3zWsUoP1u1pm2/N4yiGzluZzHvJ/qgrogZGXTrG+15PvlIPuSnveEaKHJsmwCgVLTrI8piJw4TFWbIycl6UK3Tm+B7iO+YPrlS36v1hSpqen7cCBBw1mdTQj+jZw+lkGKQBGnMUTjgUyAVYVcUEzpRQF/S46KK3hEvvy4F1xXLpHfz9vbDtR1lo/sUjhjf/T0a4nqc=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS2PR08MB9786.eurprd08.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(38070700021)(56012099006)(261021121427099003)(261102123227099003)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003)(18002099003)(22082099003)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
 Dbwu5x52pNtXSc0lotSIUmwMx8NGNwewHqFQOmIDPwBz8RePPPjhPT388adyQ+XPTOndJSGYqkGHNJgNOiwETfwp+ciEDHQt4s8liygwgUnd/rtlTrVKUVlNSQLDeJZSS9u0DOGvlyYbobo55oYFw8Wtht9NhwoZ++wmQXvVPcChiXzsib75oU6CQi2Rb6p3Ts1mbu+PWju2t4A2e4IW6ePpbtZG9ZpVOYonJRGfQmRX4RE5TnQq14RXrQL9O+vx/RFG5TeKiNLXla6YE3I8O0bGnjqozTw/Y86rNvVtEV2C5kdsB1hYla6D+IHtWXCBjyBmuuQAzRxjjcUcVX+0sw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR08MB9643
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 ZR1PEPF0000E45F.eurprd04.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	79be9361-c35b-409d-7809-08df51fa9396
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|14060799003|35042699022|82310400026|376014|18002099003|22082099003|56012099006|10067099003|261022105027099003|261026140227099003|261028144727099003|261102123227099003|261021121427099003|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	kXlOHVhCxRz199e11MysPi+x/vNUYd4eOsnbQ1ZdyPGRDrj7QHqq9X48hdxqzs98kBQOaMT8RXS28Q3KChF91/I6D6yMShyshdtVK2RTi3OI0VuBq6ojujuUIJn+qj47ZyqIWj7PmlsI+UWGMomibMD2FQ+L9S/Sx7/idoo+9jY9TeK0QHDXSPtvCa5bjd3RBh1wQ+BuE4Jj3PmGNBvmtLtQ9khWJ2FvMAZIWOQqme+OgqVnB/742XYjuN420WVX5Qbo56SS//UNhHVjQ937muIvGxLJCahyuyMFc7jgRj1f5rFPujsdGDkpn/jEcRogZ1trwggS3f3pcBNv//aEdCvy5+kaNrR1WSiDa597uuO3P8qHNS79DSinmRO/q08jdpAd7ZW0RGe++V7NWC7ULGGKnJt7UUGFZnhmMsuslbeGeZ6qaDRwRHvzNg2MYK6QDGwcDc/FhT4QZt/CVWMXEhlMWkAhhJYcINJ0bYFXnHTtcEgwbHleUiscufnGR7rP4B81Bs7x4Et9rm5ifJ/cBoHOHmbX+Nk0ycDCzacQF1JiH3DvWGXmyGfGVnU44sHQcaa5zod7Kuf3oH8VwDm+bTTjLIMyojnISU2SFutaM94QfZzfhJZsMKccS+aweXK7rfkoFbhzzCvOzJfB5VB7LwWKON20IPeOcLj80XVEFvcsyCz8YGtWMvPhmEf6XCXXDAm3ykZEXybfeTjb163Iew==
X-Forefront-Antispam-Report:
	CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(14060799003)(35042699022)(82310400026)(376014)(18002099003)(22082099003)(56012099006)(10067099003)(261022105027099003)(261026140227099003)(261028144727099003)(261102123227099003)(261021121427099003)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	hBGDvx+Biadp6sxoLTXKya02xp22iqmNzkRGbYFkvso1lpLvduYlG730WdH3rXI/WfzadtNb4MXyE82mjhZkfKtKyDiFzC9uTpGZhSunuXD2PBQd3/fqgJ4rBEExODQe8g0MhsGqHZDKDwPZawkdupyHWfHMXgtb4IRVIqLZuiUOsNVk50gKC8sG5EF/FINiehedQD/ynZuBIuJ3t4czF0xG4pDVuEr08RcDF0KPeHMB0vVi8ei9TcAK/DqsuF9gTcnZzLhXmmShffMSFlqdhjPpOKMIEryTrtMqJihQBfsjMxe67WpCaVlvBYEhhk2V4XpwqOK5SSgTvxYuzQShIffQwO2WV2hb6A/lF3cqN0/syuwKK7wlXZVHV9b4uEL7FymbxMl7cAzumOohHfuyp8iAYUsmsaHnLJhVfUoPdeRNFxak/+3C+FWwfTDxpS0S
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 11:35:11.7083
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4f465fd2-adae-4caf-bcb8-08df51faa860
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource:
	ZR1PEPF0000E45F.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR08MB9617

Hi Marc,

[...]
> > > Thank you for your contribution! Sashiko AI review found 1 potential
> > > issue to consider:
> > > - [High] KVM: arm64: vncr_pfn_is_cacheable() checks VMA prot instead =
of
> > >   PTE prot
> > > --
> >
> > Make sense to me. Inspecting vma->vm_page_prot can indeed misclassify a
> > VM_PFNMAP mapping whose per-PTE attributes were overridden with
> > vmf_insert_pfn_prot().
> >
> > vncr_pfn_is_cacheable() will resolve the actual host PTE pgprot
> > via follow_pfnmap_start() and check it with kvm_pgprot_is_cacheable()
> > instead of relying on vma->vm_page_prot.
> >
> > I'll give it another day for any further comments before sending v5.
>=20
> Honestly, I'm starting to question whether this is worth the
> complexity. I can see the appeal for memory that lives outside of the
> kernel's view, but having to deal with devices on the VNCR path is
> absolutely deadly.

Fair point. The goal is strictly cacheable memory outside the linear
map that the guest uses as RAM, not device MMIO, and I agree that
getting a device mapping wrong on the EL2 fixmap path is not
acceptable.

Let's drop patch 4 from this series so patches 1-3 (the fixmap offset
fix, the AF update SEA fix, and the selftest) can move forward on
their own. I'll send v5 with just those three patches if you agree.

If we revisit non-linear-map cacheable RAM for VNCR later, would you
prefer an explicit opt-in from the backing memory (similar to
VM_MTE_ALLOWED) to rule out arbitrary devices, or should VNCR stay
restricted to memory with a linear map / struct page?

Thanks,
Jia
