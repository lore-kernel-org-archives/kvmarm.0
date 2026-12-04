Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.84.62
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796377934;
	b=YVXzq92lYW1eaei+FWA/Z4hR3bTHgA1nRSKdxOo3mucvHkoEaIwl1rVJY/GaRvOOTwiX
	 115rBhZIWFp/nOtxqEuFivki1gSKoO7t493Akyj6RYEEHNdZ+PdiwvxvP7t7KrFdA8NeT
	 Fa6A6Wu03VdKdjxmmcXaewmGkk98Mep0TQtpjIL8jScwCQIUNPZLvuvyiDmwWdJZCsNGE
	 byp7lmiskNecHq60nBVukp1ScfEiYgY+M7u3+0Yw7MGU7qR/HP2d557ceERSWcde09g3e
	 bV2sQgwr2Rimb/D/JNZOhE7e2jCuKX6b+30SJQqzhdzCI+fmRtc2OWwXmbSo8RAyDkg==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796377934;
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
	bh=yyBotoSJjGZK3aWAR47qPOJPTtzTQyGKfKCpV+GcJkg=;
	b=NhK1W5MXgG4MSmjUmcCgilZkAYdE1+39r/Xy4jRxEBscHImeDzkQErigez5lXokOH8nD
	 aAYRq2VWYUBLvz3dfRQ88Pu+NbLnLFewHYs1+4iQYYaTRzzZ1iiKJlXgp/1q3hwUt/mP4
	 Xt1pg/cjk2bF14ceeoX19pg3TgKKH7FDyyM4tSaL3TUBdGR2Bj8SdGeGGCqNyqT07ZG7o
	 i4FArh9u3OKnr9kKb2y6bxDzyzjAoFmIpbpMKh95nj3gt88X2HQtHJXPwoJJRtC8impyT
	 mr3QUCz6nlz6GsG6keIDqHxxkDc2zTQr3XmyfJU1ChKGMbkDslGEObOzHd32f83BttQ==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=WdPy41wV;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=WdPy41wV;
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.84.62
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010062.outbound.protection.outlook.com [52.101.84.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BD72606A322;
	Fri,  4 Dec 2026 09:52:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BD72606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=WdPy41wV;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=WdPy41wV
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=L/UZbCy8yye2o2DoGSHRTMDe2LV8Ix87KyMDtoa4guODeWIp8eUCix0fhgAkpXJW1ivgTZZL0m6Xi6nhngbAD8rqp+aSb9HlvCUzJxUU7M+jl+C5Sv+hoMe90Ck3+Nf+3leUmxTCtsRbnC/zTePh1hDpSHvhRlI1RPGWJe29dLov8Wc9BQYk2Y1wOiSj3hmFVVhrJY2MepzYb8ntec1IXieTzfdoFcvwEmFQWPDES8AHyOwUnunzvnwXFUB1asoBKOmaiMkKej1UTj9N8brMMn/zWCFqFinsuo/w5VbGXdrDNGSdGTi4yxJnT4ZzfJjtjXDrQ4ODd2+2aULIPG9jig==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yyBotoSJjGZK3aWAR47qPOJPTtzTQyGKfKCpV+GcJkg=;
 b=Ai9P3utEEgUXw/CoQ369F/bAGARLI6eHAU34xIT6BvUwTy2Td5nPH1MCZIGaMpHacKnpco1xqBTM8CHFaUQT/1bIZFft/k4q8ZRjFk2vlZ6Ktyfe195mi/d+x6k5OrNGRtbZhHoT6yKh8u0pPxGo8UmrSCeNVn4F7bE4FJ9VuEnlgvNaS7OO1HU0H4heC9F0DZUktxm8eA8fVaMYgNchY+d9EwkdQ0bX8lwrEGz8pJJypS3WzGjHh4zIQgJDiJeko3CUKjjhR2P7wgZX8KZdMnftDeixxK/sc7OO6BqyTgV1OsJM1tKQZAxtziwpW4Qfps4AxHgeA5tWTPIaX2Qixw==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=kernel.org smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yyBotoSJjGZK3aWAR47qPOJPTtzTQyGKfKCpV+GcJkg=;
 b=WdPy41wVDZY89NoMvJCfnaG3DW5W3ByW/hgN/0Yz8F3x33fQhuU6mfbWFQMVT5Fy8S8JNSa2O3dOlw4w9lbKmUuSaR1xsA2JbTXELHytPiJRSNAqy6edchTO1WIHOsD/qdMN20wPt8ho2ANHedwDiB/uKuwDfDbTbDwLE4W0a4M=
Received: from CPAP307CA0006.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:3::14) by
 PAWPR08MB9470.eurprd08.prod.outlook.com (2603:10a6:102:2e9::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 09:52:06 +0000
Received: from CPH1EPF0000052A.eurprd05.prod.outlook.com
 (2603:10a6:380:3:cafe::2d) by CPAP307CA0006.outlook.office365.com
 (2603:10a6:380:3::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 09:52:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 CPH1EPF0000052A.mail.protection.outlook.com (10.167.241.165) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 4 Dec 2026 09:52:06 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FuS9DgLv9SCozBA8EhB4rnBXzsR+uol0ahLxTvAzeZJd67T0a56wgPam5UOMWZcO1ygYB04ZNTdXWXezPICs9jrIoe0rLzncqRDqC1LWxv7QbRKFqmyIHgOP9qphVrSwhbJL2wqLO1BdjzWsOBg/LQUGHe8m1sd/AGd1wwCtjV0Q/LrAV88C78iwV1R+9eNKMgCq5h20dzlCjAO3GEv8AuswmGOIpNvmHZE9kgAHTz9qPO+kV+a6pNdxIsd6qyyTakg/N1RcU7wkSmEJbmh4D9PnCefBPkHxgSlsLTpRdlVq+UVHsWmVIGqV4qaDXbtLWEOgyMbGAxkNE3xC8OTFEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yyBotoSJjGZK3aWAR47qPOJPTtzTQyGKfKCpV+GcJkg=;
 b=l08X6MTm1NJH8paE4qxX45VHMiYj+DSIC6MK1IBZbqo4V87gOUYdHvjYpXCQM1OnFZ29ca/9UPxT4xpBU/1sJkCej3cK56avGXcTH2FRBCI9/J0/S9gPbD7sgQ083mc8s3H/rkf4XOyB90VtvHaacqSUyZ9K50f7A+NABq4cbEI9qBggkAVDRY1Z/SMntZHGLGFHaaw1mkRLH9y7DLAJdu7jAHPhvHagQz/CE+HSKWemy9SKRGaJmN5o7FwwxOmS2uqkr8Z7lx/Qs8kLrpLD62//kMaM3eJ3CgpAG+zZeE0UCiatCDFYhD6qfNAeg2UZydEE3+PaIza0oMHbtWysrg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yyBotoSJjGZK3aWAR47qPOJPTtzTQyGKfKCpV+GcJkg=;
 b=WdPy41wVDZY89NoMvJCfnaG3DW5W3ByW/hgN/0Yz8F3x33fQhuU6mfbWFQMVT5Fy8S8JNSa2O3dOlw4w9lbKmUuSaR1xsA2JbTXELHytPiJRSNAqy6edchTO1WIHOsD/qdMN20wPt8ho2ANHedwDiB/uKuwDfDbTbDwLE4W0a4M=
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com (2603:10a6:20b:605::22)
 by WA4PR08MB600330.eurprd08.prod.outlook.com (2603:10a6:1d0:33::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 09:51:31 +0000
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155]) by AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 09:51:31 +0000
From: Justin He <Justin.He@arm.com>
To: Marc Zyngier <maz@kernel.org>
CC: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
	"kvmarm@lists.linux.dev" <kvmarm@lists.linux.dev>, "kvm@vger.kernel.org"
	<kvm@vger.kernel.org>, Oliver Upton <oupton@kernel.org>
Subject: RE: [PATCH v4 3/4] KVM: arm64: selftests: Add a test for VNCR_EL2
 translation faults
Thread-Topic: [PATCH v4 3/4] KVM: arm64: selftests: Add a test for VNCR_EL2
 translation faults
Thread-Index: AQHdgxVFVhV1dxjzg0asty0ObsYyR7dLKWYAgADyLdCAAH2SgIAACqPQ
Date: Fri, 4 Dec 2026 09:51:31 +0000
Message-ID:
 <AS2PR08MB9786A23A4D2BCBB647795D74F74A2@AS2PR08MB9786.eurprd08.prod.outlook.com>
References: <20261203105805.165749-1-justin.he@arm.com>
	<20261203105805.165749-4-justin.he@arm.com>
	<sashiko-outbox-247660@kernel.org>
	<AS2PR08MB9786DCE4869ADC9C8A88AAADF74A2@AS2PR08MB9786.eurprd08.prod.outlook.com>
 <861p7xxvc4.wl-maz@kernel.org>
In-Reply-To: <861p7xxvc4.wl-maz@kernel.org>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic:
	AS2PR08MB9786:EE_|WA4PR08MB600330:EE_|CPH1EPF0000052A:EE_|PAWPR08MB9470:EE_
X-MS-Office365-Filtering-Correlation-Id: d914b30e-15d4-4c4a-a025-08df51ec4191
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|38070700021|10067099003|56012099006|261102123227099003|261021121427099003|261028144727099003|261026140227099003|261022105027099003|261026121527099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info-Original:
 wMUFMKLBdyRp3Zyb1Gl/gw13knt5jB5Pmq0VTh9fFOlIaPaaACUNEsGIcpEvlpH+XvF+zxfou7ppw0h7hUmey2f+FBBRtYLio/+czvtNWPAHaOLOMooVC8oQI0MkPvf1nK3fjtUTqeKaE0YrLJJBw3bvFw47Cl30YILlMchzbBI+XcxMhjtYeblTTqBrRJTPqxKV8BK46HoUJDCuyoDGGN8ceqjAN77jv70jpTB9TC1mR1h3A08NjNq2GkS+1Fti+l/qLfzb/Txtr16J8U4RPNlMMX2SxiJClepZc0WL1UhD7IHeoxEC3i42Jq8MJ5VtdiBE6D+W9wOqdxPeKSI62ghzksL+HDsFKRZslfxnl5Xu+KTI89p3cnrd9XjMlH79Czpdnany1uSd2Gs4IfRHs2JgmDeJu+KtUvZWyjlxP2uFqXnYULvFOefd7j7zKOSnbjGvcEzWOujWsJmOCmYnKKAWRzbqTNkMGC9E4knqejqgCMjJ6Unm1xoJkDodUvdMUCzLiqrrIWq5fKhku37AjsOdERhZBkEyKr0XbXoo0Nwl90iGBF5r6UzGH9vCsgfuffqxh5UT6VL+egerFi3EkHxyeB55m5KC532XgGjZQLnctVI7sTSc5hhIkLIjkWkhqHT8kd0UjRRE0Tbnwv6wT9hLacXFqwtIwJJVza2h2Tv+Hf08SI4SgKI8CIWT+7hOzbh220WLG5XnlQKSDi7UIEc+NXZOmcD7fggAQztuohc=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS2PR08MB9786.eurprd08.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261028144727099003)(261026140227099003)(261022105027099003)(261026121527099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
Content-Type: text/plain; charset="iso-8859-1"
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
 oUy0u40TlO4Yhzs3nRnw79j46MRfRYKKdKyd7p5TcWDgmL/FYUAPojes9rVziCmeNv38qkJFyoBZugzP8Ys3x6xKJRGVEpUtZ/dBZUmEkywYW8D1Jh2FGt/5WkN52lbFc4vPu1iu5tz2g3/3INR5yutOr3M6kobiPVGKqjVX5JXwCAhd0nN3MhlcI6KTQK+InDRZp+s2YsHjJoPRAUd06y12bmtBFJjpGWyQdfEazX6VK7utOc29dCI/Hw7QkDNmS5sOcr/yBid4QaUIbWLUXBPUwoMg2jUU5HF+Js3iJ71Z4I8h3d0l2FqzsszTyk8sTok5FGyE74iPDKm+IGn8jA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: WA4PR08MB600330
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 CPH1EPF0000052A.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	b3f738ae-8312-4b56-f7a5-08df51ec2cb5
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|35042699022|36860700016|1800799024|23010399003|14060799003|11063799006|4143699003|6133799003|18002099003|22082099003|261026121527099003|56012099006|261028144727099003|10067099003|261102123227099003|261026140227099003|261022105027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	1qtmQcSsWjkUMyB4x31d6hYo3LL6smaHqpFEaOwHLEjIvBG9fpc9urCOI8AOTV8LEJMxMnw7c2zIKKkunL1p1PUCRmnhHXLQ0Yy0hw0d1mnLdHsYoRivPJXccgcMGpSYwrnowNHY4zuhLbfhNKzb43QNW/fhrkzRsJdTlk3gnkjty60hfSeUu0lvZuz2esGmhmF5BbqApG3ZffZ0FkJd8T4frhen1wcGWpT0IOAMXeFthZxzqRbOvX/M28UZii6Pzs5yHjU6fspd1XmR0TbOw+PzVgHUWnhH1setCXDo9Ya0bpz3Iag4cgG6Vkof1un8CPfPvCYKOZeSSsyxe+KabLf1cW4tm0S3cFCyoYZ63bOgT9lmIaVlt+o+WNaca3GX49nWCYumvBt4q7A94srN+pSpCkok1RlNXk6qGCcXFjHRCsQakFmA1JOIAvdgiok0mfmdqVuj5UvZ5Mr9A6vcakqSpZjbHvNzatnAIYiI3VK3SOoJ8oGM24BUSAdn5MEhX/Ow8O1ufidDQ+XjQ2t8dTb+EBpIn3b02NhgACSStm9nP+2IphGhWgMEA8zPUqSkqeS6lhMvII/fefcqO0b2ameTZ0c7Iwubvk1boT2XvAW22RlKXqoqtRDuV0271Il7CgFVBmp52qZm8gV0Mp10bcE0dR4wJcMVQ6VlHuNeGIVpkjogbSrOuSXj0xb6DVFDvQpn398H6JBpuL2Sc7vdJQ==
X-Forefront-Antispam-Report:
	CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(35042699022)(36860700016)(1800799024)(23010399003)(14060799003)(11063799006)(4143699003)(6133799003)(18002099003)(22082099003)(261026121527099003)(56012099006)(261028144727099003)(10067099003)(261102123227099003)(261026140227099003)(261022105027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	LINgMuaIjtywXEo/J6zfrujtmDtBfV1okJR2sDk5IMiSFutL4ulK3x4SqR5MHSNf5WU2mFq3lKbFdsNK1+IlqPxMKPD+AKS4wClqCQQunzmlbbaBvARsh/r/kj1OC4HgH/EpYpD6eplYbKA4aojGmey+yy8juhGDDOKZ0qBfZ6uTfc99ptL8q+q/wWdrFe9tNENFWl0mizbIk6NfifgxLBojKe+nid6bGnhqv2hWMPM3/a5SYhdNMtYKokL1XjDVxl7x0Aibuk5ixuJ1l3/sBs9u3HMXYtJ3TQ/0APSXvURKdZH2RWHI2J9eoIiNQ8KjiUxI51B5VQAVRub1kwGgMlzVko974gPIgWGznIUMUGgepmYdg+4AKmP1H52g60Om6kQUZB4VspO4gNVxC6JjzHXniCinfSNGSU2r5ZgrQuvoFDnEd92CqCagf69i0EXF
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 09:52:06.2607
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d914b30e-15d4-4c4a-a025-08df51ec4191
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CPH1EPF0000052A.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR08MB9470



> -----Original Message-----
> From: Marc Zyngier <maz@kernel.org>
> Sent: Friday, December 4, 2026 5:13 PM
> To: Justin He <Justin.He@arm.com>
> Cc: sashiko-reviews@lists.linux.dev; kvmarm@lists.linux.dev;
> kvm@vger.kernel.org; Oliver Upton <oupton@kernel.org>
> Subject: Re: [PATCH v4 3/4] KVM: arm64: selftests: Add a test for VNCR_EL=
2
> translation faults
>
> On Fri, 04 Dec 2026 01:46:35 +0000,
> Justin He <Justin.He@arm.com> wrote:
> >
> >
> >
> > > -----Original Message-----
> > > From: sashiko-bot@kernel.org <sashiko-bot@kernel.org>
> > > Sent: Thursday, December 3, 2026 7:17 PM
> > > To: Justin He <Justin.He@arm.com>
> > > Cc: kvmarm@lists.linux.dev; kvm@vger.kernel.org; Oliver Upton
> > > <oupton@kernel.org>; Marc Zyngier <maz@kernel.org>
> > > Subject: Re: [PATCH v4 3/4] KVM: arm64: selftests: Add a test for VNC=
R_EL2
> > > translation faults
> > >
> > > Thank you for your contribution! Sashiko AI review found 4 potential
> > > issues to consider:
> > > - [Medium] KVM: arm64: selftests: missing vGICv3 and NV=3D0 check via
> > >   test_supports_el2()
> > > - [Low] KVM: arm64: selftests: vcpu_get_stat() in TEST_ASSERT() can
> > >   clobber errno
> > > - [Low] KVM: arm64: selftests: nv_vncr_abort omits kselftest TAP
> > >   reporting wrappers
> > > - [Low] KVM: arm64: selftests: empty sigalrm_handler() mishandles EIN=
TR
> > >   and timeout
> > > --
> >
> > All four points make sense to me. I will address them
> > in v5 by switching to test_supports_el2(), saving errno before reading
> > vcpu_get_stat(), tracking SIGALRM with a flag and setitimer() while
> > retrying on unrelated EINTR, and reporting results with the kselftest
> > TAP helpers.
>
> Whilst you're revisiting this, please move tests at the end of the
> series.
>

Sure, I'll swap patches 3 and 4 in v5 to move the selftest to the end of th=
e series.


___
Best Regards,
Jia He (Justin)

IMPORTANT NOTICE: The contents of this email and any attachments are confid=
ential and may also be privileged. If you are not the intended recipient, p=
lease notify the sender immediately and do not disclose the contents to any=
 other person, use it for any purpose, or store or copy the information in =
any medium. Thank you.
