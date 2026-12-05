Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.70.34
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796434398;
	b=S3Tvt6skkA2YW1U+/dzSyyHf7cPwW/kY9TIYaAF75zl7YNgiSwbdbfFvz6leAH/jlS+5
	 W6VC2+fko0qg9AMfy50UZqbqwpHrzSowaLL2jpU1UVbhTrsGWrew5vog/LlgjPK8uMyS4
	 kZD8/vNhCjiEjTs5eXnzlKV3Fs+m+VuT9Ptrb2MNu+RX/suX9HLFPI3w31z0ElKhMtBMJ
	 Stv8xp5CvlZ5NWSRk8jXGzfk8nD48Fat93TA7e+p7Su3i5pG92ektUXIm10e8bVL0L93G
	 6evgwU3r1yJxiYRiTbWBwXv1c/I4T4J7F9ruaWQRSnCJ2BVJ42V8mi6SiS5D8hY4gLg==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796434398;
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
	bh=AL7uEINq9v3lvHOSZJCVXSe9HQEDoTR0pCpVzqlVv08=;
	b=sZVZq/sC7DZpv2KiJdd8Qq3arIGjG89MN5//FTfHngH5tuSI4ScUh59Cx5EX1diwdGRP
	 pWWvhxDNClDCcNzn/v0TFleb11FjAvku1kIB6eMQnrzfrK8zOmC+0zNUDyqZxg/hJKVrS
	 YEQrjKCbx9yjOHx+JXMHdhjv3V3ucFjXGmBgysDmYvxDRqQyMi8vPTGY/IaSdPqvY4WxX
	 V+bBr6nT98Tqth02Jmxo4wNTB8kDOraBVsrDssYnGGPPKKHn3KE++R3mPny76DqIJ2XaC
	 bNU3vkY+VLfSrt5pc71EIRkJiUzfYMVjhaY4+UsgyylpQz+EO5kEhNEyrh4lIaM2JWA==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=pWKqLevH;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=pWKqLevH;
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.70.34
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011034.outbound.protection.outlook.com [52.101.70.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C699F606A680;
	Sat,  5 Dec 2026 01:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C699F606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=pWKqLevH;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=pWKqLevH
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=Iwosg65ggYUHUF5CmjhTO6tT/dHzZPL2UdwDgOEHkMxyQZbjSn+2+I+JMCXlf9ojCmwsN2zhdxX5aKzuzcXkgBLrZ5U9sTOSf2/dN6UmS+qQzPCO7Pmwg5EvjxGE68sQt5e6X0QKEp7pqRwijR91Ia41QYnUjf/coMrK7ZmwOeIE4X4mn7m/evmHs4qxF/qLRndPeOU05M8V+oxBu00Pcde4v9hsg+aX1iuOnA38fIgL66W/biX2E+R82AQw7z5llrRJrjwnD1SSuOsy1C1Nul0FX0YJLRuqg1ZK61pM3JtUoEONQ3x5HELwNcWQrvl5vHq7H2Id8F/GO3TIyimh6A==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AL7uEINq9v3lvHOSZJCVXSe9HQEDoTR0pCpVzqlVv08=;
 b=EwUWZmbRFAzLnniHbIJeNzMKGPx2BsNQwWkFYXwUnjpocJIG74LV4yJIBM9cIKHVW7gUKzpRtlFyT5BRWgtVl0IksqVKeM0MAj4gVpJScAuYsiDNqrgDWEtVjfZOstRuwhSFsoVBzVzjFKA0Ec9PdHxSVCJinYkzuOjhIkthDitM1WfdI6EDQQ4a4teSZgdmXyhhh6zkJXV7q1nu67PpzNalZGhXKX6k4UchlUDx5agAcxFPHDm4/vLdC/Xe0qTdxYFxgo29EgD2j+QNv5fFKXuyXbMgJX+CvNTE3q+F0kxjGM5VnoZ6zGDyfsliXihynzE36KbNV+W8268g5bjk5g==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=kernel.org smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AL7uEINq9v3lvHOSZJCVXSe9HQEDoTR0pCpVzqlVv08=;
 b=pWKqLevHgM1vmEMpmj8CycqzetcJ/dqdcdND9UpBU5W5qroLYDz5in8h6jkB5rVEv/utVnB+bsHtG+QTfWQFbOSDJ8B/7OU/krkdcUD+PI7AvILTHJKBPmLd83uFF73sSTt14TLrq+oTie32jghChBq2HtQy1mtlQ6Y4O5fs7dU=
Received: from GV3P280CA0074.SWEP280.PROD.OUTLOOK.COM (2603:10a6:150:a::34) by
 AS1PR08MB7538.eurprd08.prod.outlook.com (2603:10a6:20b:482::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 01:33:09 +0000
Received: from WA1PEPF00009B3A.eurprd05.prod.outlook.com
 (2603:10a6:150:a:cafe::4c) by GV3P280CA0074.outlook.office365.com
 (2603:10a6:150:a::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Sat, 5
 Dec 2026 01:33:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 WA1PEPF00009B3A.mail.protection.outlook.com (10.167.242.40) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Sat, 5 Dec 2026 01:33:08 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uiCdeJWk4Z8sydl7Ott3UPwy6JMuITB5p1SM+n7S8dKQx/egF7H1R+rghSZEfdekuOm0mjfwRoF+nuLUOQxrH53iDdqxKyViS+EnWyxBkjdTY2kz3si2LquiwgP306P3UDbekqOgXWwXZxUg9JGxI2UyMzmKcg+ywg1jL+cazEUMyAAMD3viL+E4kMXYSpM8aCjyrWkFIkl76LZfQRM5/qEmR3fPk7JNXzIiU6Dv6xpOgjRT9HEVVh2v/pDDvgKi+IMjkv1ty07SD61yxvHEVIDwj2U1Vvl4nOXyVFvvwjR2SzIWM21Mqnivn8D9UnbxOc6SQ0PtSJfnuqBhkrzCoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AL7uEINq9v3lvHOSZJCVXSe9HQEDoTR0pCpVzqlVv08=;
 b=BXhPFZC+r3BVipGEPt4vZFZxogwnr/dSbHZpzzbNlwVCk2037p/4fchkx1ijgLNp2zri0+cxhfxpOaSA81hE2ZJv6HRfXK+oa9wbWdEJtOAffVH3iYk9+W2UI0ikCOW5q2BiHq71TA4NujKZamPZaBqk0VOsLUYSvZuWYHedFLczz6v2eMNcHp3Vors4zZ6zrpx69/bRuqbYbQD9w+Lk+e/pW9MxJG7U/jNBX4sk0CXBuuS457zbbCdXtzqchC26YVtEbwRM1p6c46L1Hwpfjt0pslDRR+3Eoi2/L/F8Tgz6S+V+bFlsdm0v991XWTCv2YAR9pBLLg7+KF3RH5L40g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AL7uEINq9v3lvHOSZJCVXSe9HQEDoTR0pCpVzqlVv08=;
 b=pWKqLevHgM1vmEMpmj8CycqzetcJ/dqdcdND9UpBU5W5qroLYDz5in8h6jkB5rVEv/utVnB+bsHtG+QTfWQFbOSDJ8B/7OU/krkdcUD+PI7AvILTHJKBPmLd83uFF73sSTt14TLrq+oTie32jghChBq2HtQy1mtlQ6Y4O5fs7dU=
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com (2603:10a6:20b:605::22)
 by AM7PR08MB5303.eurprd08.prod.outlook.com (2603:10a6:20b:102::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 01:32:34 +0000
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155]) by AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155%6]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 01:32:34 +0000
From: Justin He <Justin.He@arm.com>
To: Marc Zyngier <maz@kernel.org>
CC: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
	"kvmarm@lists.linux.dev" <kvmarm@lists.linux.dev>, "kvm@vger.kernel.org"
	<kvm@vger.kernel.org>, Oliver Upton <oupton@kernel.org>, nd <nd@arm.com>
Subject: RE: [PATCH v4 4/4] KVM: arm64: nv: Allow the L1 VNCR page in
 cacheable PFNMAP memory
Thread-Topic: [PATCH v4 4/4] KVM: arm64: nv: Allow the L1 VNCR page in
 cacheable PFNMAP memory
Thread-Index:
 AQHdgxVFLMgGE7q+ukeMzFGm7RxdH7dLKU2AgADzKBCAAJCkAIAAEZOwgABU8YCAAJZsoA==
Date: Sat, 5 Dec 2026 01:32:34 +0000
Message-ID:
 <AS2PR08MB9786838D0866B12FABFBFB2BF7492@AS2PR08MB9786.eurprd08.prod.outlook.com>
References: <20261203105805.165749-1-justin.he@arm.com>
	<20261203105805.165749-5-justin.he@arm.com>
	<sashiko-outbox-247659@kernel.org>
	<AS2PR08MB97869313823395285097E872F74A2@AS2PR08MB9786.eurprd08.prod.outlook.com>
	<86zeulwdgn.wl-maz@kernel.org>
	<AS2PR08MB9786C24D66FE66C1F5CEF850F74A2@AS2PR08MB9786.eurprd08.prod.outlook.com>
 <86v759vwh4.wl-maz@kernel.org>
In-Reply-To: <86v759vwh4.wl-maz@kernel.org>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic:
	AS2PR08MB9786:EE_|AM7PR08MB5303:EE_|WA1PEPF00009B3A:EE_|AS1PR08MB7538:EE_
X-MS-Office365-Filtering-Correlation-Id: 5dc602fd-f165-4930-1abe-08df526fb78e
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|38070700021|10067099003|56012099006|261028144727099003|261022105027099003|261102123227099003|261026121527099003|261026140227099003|261021121427099003|22082099003|4143699003|11063799006|18002099003;
X-Microsoft-Antispam-Message-Info-Original:
 rYx+9qtV9C/9I5Wri1hFW9pD4KPni1PwShT4SpK0KoZZOUUwjqwwVcTY/TewjCNbEPuRQHEYymoTyF8z0Oq1Tx1kcwMyviMMiUywCOHpoee9bJ6V8VueGWZ/KXVttGxwhaNttY3I/vUdYyjJQo508Acs5tJs74DOB/e0vJqHJUTBdWbwzNXtwJ/UKZVNsF3J1553TuMR/2G5u15rLYkpISUbEj+XhtRAZ6hRJ8Ru3xERkjYlMSM9G9EXJHALAuD5FPZuz2lJE5I3X+mY3A6QSpaK6eqFvDtybZQWCF/STiQXftwhQtbaJ0ByvvtizQNzLuLkUSXxqJhMYX9R5s6c6nasET1Z+7Nnj3wcLq4XnBmiJAG4uK7ZWRRD0nxre57iMYpwytGB8ZAF7VE4zgNf8+9negl2vphRbLhn9XpjFUWzaa7kFYjmzsxIuzQgtqC8iksaUh5VjEdRj46R4tp+YvQrfr+MxTFZ+IYhR8GUjn3D5UfQre7SCG8tpjRlEDdZjl/rDWvXacFyXeRauC/2xfi+9x7gB3mQ4pIZsM19xpZN5w37j/9Fs8lC+j2jpr7GaltMYLlVTdA1dofk9ApbR7m1ODkLbOYYJJbKgBs0c3LVDEiwJUIjw7Izso7o46Xdb3WWCuVB8SViY/FdoeKP5YJPEIrdwbq7WW9DMgcvlenn2nuk9yHQw+YRn0/pvWjdZBdtqbNM5rHEV7Fmda+RvfMKmdoqTrC5Ft5RL0zFy6A=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS2PR08MB9786.eurprd08.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(38070700021)(10067099003)(56012099006)(261028144727099003)(261022105027099003)(261102123227099003)(261026121527099003)(261026140227099003)(261021121427099003)(22082099003)(4143699003)(11063799006)(18002099003);DIR:OUT;SFP:1101;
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
 WHY54/MynLd7E0PoXc1w3HR+KtGv6phF9A4Sn+MmBSysQB6DlTg2O3pDD2EOI1Ms68b1caOjNOgm4sPTPs99r4Y65Wcj3oCuVxCazSrk0SmCteZ4jmPEUyTUDSlk1MXQOyaohULtBs8gth/2teNWcIVyCi+6DKWX1f+JaRKhEoLZBp78pJ1pRSyfozBU5W0qe+OCH9rWUw+VNaYX4WMQ5c/dhvvuM2hk7IYp4UKOfgbZlyVB1RLh9nn4NDtHkjyLRvJ6kKxuaP/Nd3MB2tWc3sqoEuEwfmFkEPlPIHmWaIU05M73Qx6JCsoFC32diacrzlwACeIQ95ttZ5qd8Q/Gdg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR08MB5303
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 WA1PEPF00009B3A.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	26d4f6e8-f7b9-467f-e23f-08df526fa32a
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|1800799024|14060799003|376014|35042699022|36860700016|23010399003|11063799006|4143699003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261102123227099003|261021121427099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	kLWeHLjRPQ7b7SHobVIyhtnl+LRxpeWcJT7AKliVN6poZuVX3HizpKELr3lM/VYmKrdFVaKFMqFLt7l/QTpKxXKDkKls1ENEX3i2wouR2OgFOReOaHYcIf4yyepZ0pVm2lFU5yFGWLkiEbtMO3vwB5r01/bjkCm6Q3gkVmuROLLixnk4pHpBbpqMUgKRgRjBEVxE//jP2f2cJqOintn4T9D2uMDYEChwoJiV4IgyUvKuYWkKc6s5fEMR5rS/YkgEBm2O3qeFxKL1ys1/H2lY9i26pNqCQT49o05gReOYMdGZUFmvrCyP7YtqYmOzmt5ZPLVyVAeg+CLT4dhE9kfpA8c54p7V9Fp+kDJPzCAnHuvsfRVCJp1WkdvyCXEnPgdLjeJGbnwlafausIayDh0PH0lrYBBRYS2DP7HeRHbEOQrHOBOOtH5EyS/w/FNMz7Pv49fuZ4I3YsGPDp2hRlt5l4Xi42MQzBVdaNLLkTDfNrbNi7lBoSstc2U1GJcR/2vpmz6UdpTEWCygoG64G1Qg2Ow+cJySrHwyuVWcNUePSjQXizn3ZaGiHdXJKacZPdeQCy32yquvlEtRt82cKXbd7ox9YLX0FVI7gq6dWsdggu3P+4+Y0FYqrv7LbEu1aLb+EDDPSr5s/e0ZCiV7qRxUUPljlo0nvtg7gz/InVoaUTf+qfxjfm59qygmsBYGvt+NG+UsLpsNVeBSjjYvKXY4pg==
X-Forefront-Antispam-Report:
	CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(14060799003)(376014)(35042699022)(36860700016)(23010399003)(11063799006)(4143699003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261102123227099003)(261021121427099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	HGh4QMKZMu0ge5NMa4lSu3oN9VNPGaxeb51xGC9ODu3t+uU7HIqhWHZuJRdJzA6kxG5t1oESfPQOcV0ZWa+8DiWJSLoRUa7dVl+kIa/d4CvG1fy6qXsVatuSnf6sA8ArzSp6aonXFnKNm6Ec3GLetkaw/w5LsKDUXCeSjTHrrNUmZ6D8T5fZUlUowjH3tbGeMMRHp6IxErfH2Zfyf0h7o6/Ufsj2H8nSmXd8fTNHgSNC3i0oEgtFHbfYp4WMp/OrVRusrnq9NRCv8z74XoVn2Mzze8JYAYd0Ux+lmidfHbiU10VKuP6oKBmYb34NF1GH1vaIVfDi3aPcQsZ2DYqGPZnPmCUb4hJ3OCWzk0qCGUkjC4PuLC/OZI3dGgPA/yiOJ6i0dyPE33nidfJ8kKQiiBSVn8BIDelT8tVEjRBCNLO5hQRa4qKDb7RKyT7IlvsG
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 01:33:08.2416
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5dc602fd-f165-4930-1abe-08df526fb78e
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource:
	WA1PEPF00009B3A.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS1PR08MB7538

> -----Original Message-----
> From: Marc Zyngier <maz@kernel.org>
[...]
> > Fair point. The goal is strictly cacheable memory outside the linear
> > map that the guest uses as RAM, not device MMIO, and I agree that
> > getting a device mapping wrong on the EL2 fixmap path is not
> > acceptable.
> >
> > Let's drop patch 4 from this series so patches 1-3 (the fixmap offset
> > fix, the AF update SEA fix, and the selftest) can move forward on
> > their own. I'll send v5 with just those three patches if you agree.
>=20
> I can take those first three patches right as they are, no need to resend=
.
>=20
> > If we revisit non-linear-map cacheable RAM for VNCR later, would you
> > prefer an explicit opt-in from the backing memory (similar to
> > VM_MTE_ALLOWED) to rule out arbitrary devices, or should VNCR stay
> > restricted to memory with a linear map / struct page?
>=20
> The issue is to distinguish RAM from devices when the only thing we
> have for that purpose is a userspace PTE and no notion of which is
> what. Do you see any reliable way to distinguish those? They are both
> flagged PTE_SPECIAL, but that's about it.
>=20
> I'm not sure what a new flag gives us, to be honest. Ideally, what I'd
> really want is a PTE bit saying "this is memory" or "this is a
> device".  But we only have the attributes for this, and I'm worried
> this is not enough...

Makes sense, thanks!
Since I'd also like to fold in the small selftest fixes Sashiko pointed
out on patch 3 (test_supports_el2(), preserving errno, and SIGALRM
handling), I'm inclined to send a quick 3-patch v5 with just patches 1-3.
Unless you think those fixes aren't worth a respin on their own?

___=A0
Best Regards,
Jia He (Justin)

