Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=40.107.130.29
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796637501;
	b=5hFDNFZCIrgQOs4+Vw7A0guGFJUIeHtki+meypLJX9N8SxHzn7dLnX9baW8gEVSdR9QS
	 Ug4YqpTIJOsUq943KmaqS7xUqmpJtAvX6s8czZ0qtj2L83qont8P8LWLybFp2bkXZgqBg
	 XbpQFoZSSqd264s2mGCg4bXJSjSTbB5MDoQsN/2tTUFn85J9Kxr/tEuehfbmbwn71qnQ1
	 PSPsJpRlv7on4Bt+9KbHOF+1Otlx2V9SI+Puei5RrB4qPmyQkuDISnvw3+GC6nMjExL5n
	 TUbn8eoHsUz1GrF4A5/aPZq/hjmCsD3mDpHvZ93a6GIKLSsSm7ztX8ZctNKt55Z7D0g==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637501;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 Authentication-Results-Original:x-ms-traffictypediagnostic:
	 client-request-id:request-id:X-MS-Office365-Filtering-Correlation-Id:
	 x-checkrecipientrouted:nodisclaimer:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam-Untrusted:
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
	bh=3om2X28DEQ9U+Ei2KJJ6vyARyIvxXrE1XDBqDmPCvpY=;
	b=eFcO1V/xLiWRPyrWHPhWmIe3szSpUd/yXfu0Z0lBrDQbQda2eFga2lNdAC37ioEnImoc
	 YfxXmQd3gtpblkiQLPEKXHy6hndt/aOIiEqKkJiqi9SPDYcq/63iafpV0e98WvPDgbBtM
	 g9TrVccWbpkGIeZcEYTYfJiUxR9o6/N36XXnBb2a+GyYbOLTzshuRyV0RTYTVN10rXE1c
	 aIdZlfIhvfemBUrbq736NsqCtaWO1gHQwW8Yw8UJdWmfLZIyeap8U3o9k+xdHUIwj4jyL
	 NGlPHZKQUq/DJEi4Tor/GFd+Y2PST8OazFDOxDC/ZYNm1gKVkGhSQp2cUbKwacl/1tw==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=NRhOGA0C;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=NRhOGA0C;
	arc=pass header.oldest-pass=2 smtp.remote-ip=40.107.130.29
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011029.outbound.protection.outlook.com [40.107.130.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A36E606A31F
	for <kvmarm@lists.linux.dev>; Mon,  7 Dec 2026 09:58:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A36E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=NRhOGA0C;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=NRhOGA0C
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=Bt6b9G66ogbCLqZvMerR9Vmf941NQfKGGD/3XVUoYS/H8MSuN5OYA2O0Amahx8nVvVFt7CDcmIjYg8M2UevVXR9Nv0Nyuqs6TKLBogFob4PZWpzLnBxYHPzKfUjcfYaM+RPJ3GsiibINABB4HzD3ncw4IHG+rqqlj/Mik/v67RN/z1C+TDEcjQkp2LUifGSrPiGn8LQPFHEo5tspI69ItGRypDs25NFth7SeQY0CnKP9bYxhHr2JSzhiJITCg0p9C5d7Avb/8J7SnAbDSfq1Is5jC8qNah771iCJbOGn2QSd5FjM2WTHW11GP8gfmiA0NF12fyjpqknqY6hZsF5uag==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3om2X28DEQ9U+Ei2KJJ6vyARyIvxXrE1XDBqDmPCvpY=;
 b=kElJeaRwp85jYn3cRUhwpJj0nDNdUizYRhaW43mJWl695j2rzF/sOX80noJgrGWEwypJpOHzuiyecxgPU3OtEb1ygBxkhGAgigNeDxyDjltj0wPl3KZMbTHnxerQuoTLIMt6pO4GlOLlBpnQMGCF/NAJua0rR6n7NqBFlX4Vp8EJ8hc8qXrvROca9PQappXG/OjmFMYfWNMEsqO/tyXKx4HbpfrOP5Jh3AjZfFmL9epr+85RK0RbvG8zIsbdmtyj0r2MoJYaDoW5wKncN6oKLZW7TdQXv072UxfGoPA+alzPnsQqJXMsGAwzpFokHME2hGSPS8muPr4g3YezoU2eiA==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=kernel.org smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3om2X28DEQ9U+Ei2KJJ6vyARyIvxXrE1XDBqDmPCvpY=;
 b=NRhOGA0CT3gR8nSI3CyFnJez2lpH6gEkRbOgJT6PQlM9NO79s2R8OjudeOrNeWfPGyDO6RULIuJyWAQfP60ZWS+UaqAm1WsVnb1JOhJrKRv+Pgl8AOOXul8A4x7I+5sVuTHdKJSIYcHUj3YljXeOUD7sRhZ8ytruZGS228bPaYs=
Received: from AM8P191CA0009.EURP191.PROD.OUTLOOK.COM (2603:10a6:20b:21a::14)
 by AS2PR08MB9367.eurprd08.prod.outlook.com (2603:10a6:20b:595::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 09:58:11 +0000
Received: from DB3PEPF0000885E.eurprd02.prod.outlook.com
 (2603:10a6:20b:21a:cafe::92) by AM8P191CA0009.outlook.office365.com
 (2603:10a6:20b:21a::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 09:58:11 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 DB3PEPF0000885E.mail.protection.outlook.com (10.167.242.9) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Mon, 7 Dec 2026 09:58:11 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iucXQDRc+ZqwSYObPOc090wvhoNdYeiFZFeaVadXdG8V/LWSX1Ypf/NApjN89gfuv45gcob86sp4t2bNib5ELDEj0o1qMctLXDRBdIP5H7LqBrwx5vlrxhQo+95XUJZ7R8Ncj3DarVT7mOmxc4lz4HOrP5HZJQYkKlKiWPD/3eSemrKGjiuWfFftOmv4MEA3FQYgqWdZD+XLKC4zutKx06cQL9yf1kplP8/2BP6EzVoo3Z33IYLJNN53r0T0xfyKkmo+SIBmTBJDJQAuwe3ZRkqUpbjcobF4pa7yWeU6/RCkOr+4UCCqDEDBperDtJr+QnQR8TeggbOUHsgh43ZlcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3om2X28DEQ9U+Ei2KJJ6vyARyIvxXrE1XDBqDmPCvpY=;
 b=fb51pNZfcWPd6wTs+Fa/YKU3Y1uJK7VLVKmtuIhFYO9nr154c6hBoFObHwUYcyzk58Jh/u5abHqLuyzchA7QitQ+Hj2CAu6hlU1mpf114s5SQATxwH3FxNsKCwSO9YxmS7ef/hSJZ5eOVRRPH/9KCQ+cD42FduJvggzjvt+Lnb24/6vzz/BmsrDEC+e874zO6npoZInh3tyC+4EeYzQkCcsWzhbZjCKiyikn2rnTlv26JI1Hft5bgfRxr6bseCqDvesUblCaanby4dVMoOkS8NWGRcOzg9LuUQIFGzAq03p/ZhXDmbDhcWSzpwFvX9tVB9OU768LGGfaTjqD83EHqw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3om2X28DEQ9U+Ei2KJJ6vyARyIvxXrE1XDBqDmPCvpY=;
 b=NRhOGA0CT3gR8nSI3CyFnJez2lpH6gEkRbOgJT6PQlM9NO79s2R8OjudeOrNeWfPGyDO6RULIuJyWAQfP60ZWS+UaqAm1WsVnb1JOhJrKRv+Pgl8AOOXul8A4x7I+5sVuTHdKJSIYcHUj3YljXeOUD7sRhZ8ytruZGS228bPaYs=
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com (2603:10a6:20b:605::22)
 by PAXPR08MB6527.eurprd08.prod.outlook.com with HTTP via P2P; Mon, 7 Dec 2026
 09:57:36 +0000
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155]) by AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 09:57:35 +0000
From: Justin He <Justin.He@arm.com>
To: Marc Zyngier <maz@kernel.org>
CC: Wei Lin Chang <WeiLin.Chang@arm.com>, Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>, nd <nd@arm.com>, Joey Gouly
	<Joey.Gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, Suzuki Poulose
	<Suzuki.Poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, Catalin Marinas
	<Catalin.Marinas@arm.com>, Will Deacon <will@kernel.org>, Mark Rutland
	<Mark.Rutland@arm.com>, Paolo Bonzini <pbonzini@redhat.com>, Sean
 Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>, Sascha
 Bischoff <Sascha.Bischoff@arm.com>, Lorenzo Stoakes <ljs@kernel.org>, Dan
 Carpenter <dan@pereq.eu>, Yao Yuan <yaoyuan@linux.alibaba.com>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "kvmarm@lists.linux.dev"
	<kvmarm@lists.linux.dev>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"linux-kselftest@vger.kernel.org" <linux-kselftest@vger.kernel.org>
Subject: RE: [PATCH v3 1/2] KVM: arm64: Don't load hardware vCPU state before
 first run
Thread-Topic: [PATCH v3 1/2] KVM: arm64: Don't load hardware vCPU state before
 first run
Thread-Index: AQHdhS+BaJAP6lA8vUysGv7ZrhXRZrdQr8sAgAAPb8CAAH4gAIAAGh7Q
Date: Mon, 7 Dec 2026 09:57:35 +0000
Message-ID:
 <AS2PR08MB97864AE538CB541EA839D458F7572@AS2PR08MB9786.eurprd08.prod.outlook.com>
References: <20261206031105.497206-1-justin.he@arm.com>
	<20261206031105.497206-2-justin.he@arm.com>
	<oqqh3xwyszpkern4hrpvrl6ydcl2c7sncito4p3c27smv5wvis@547m3aowjrbi>
	<AS2PR08MB97865C5B146B6474A85C7CD4F7572@AS2PR08MB9786.eurprd08.prod.outlook.com>
 <86jyllwlgf.wl-maz@kernel.org>
In-Reply-To: <86jyllwlgf.wl-maz@kernel.org>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic:
	AS2PR08MB9786:EE_|PAXPR08MB6527:EE_|DB3PEPF0000885E:EE_|AS2PR08MB9367:EE_
client-request-id: 775b3f76-2b96-48ec-9d70-87162aadba5e
request-id: 5a7d34d6-99c4-4b1e-40f3-08df544884db
X-MS-Office365-Filtering-Correlation-Id: b10eb4fd-1eaf-4d7b-b236-08df54489a47
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|376014|1800799024|7416014|23010399003|366016|11063799006|4143699003|6133799003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261026140227099003|261022105027099003|261026121527099003|261021121427099003|38070700021;
X-Microsoft-Antispam-Message-Info-Original:
 3jX4SA+hNZPzzaFmogGS+1x9TXYApsKYVlvWwU7wHXCkVClxbrBWwm8z7hdZfOmizfhHTwo5BmktC2wEJMnHd+LzvpsiNHvQp0CwN6IMAkffLEPzEbYr+sMj32H8s/q4Fo5XH01d3VcaZPtFzMNgH9x4aU8R/gz5ysilmjp7fs7h39JLmFmskcPJY5BkfV32vO2p5GQonmV+tiyK5wB3m7T8O6Yd2MgZuG5Bi9v0n/igMSg/H/5ltA+E0ooHOUnzBMwFwrbsZfRiasIa8kDTP9PGQASSyX2/8B6TTOHMQ9ob6ppRmWzCULYVLMSrxEc/oQLBRfnS6xbU84OG1ZF4PWAqs5ch0Giz/fySdQdidy/QoVkutHXr1Bvzxz9LHUmRo2jkoweLi5lsoUS6ECdpM7H2OGr9H34zGWoZlb8fBKBfpzGX3b68Oa8m/dRU+RsO7AGURtr7E/e9Yt7XwxA80aIFDKBqyiY6b1UUewua7BaqG/z7ViqQz+4K6dksO6WHzD4Kq+Bs2KTecBCBO6p5mvmzNQyk8b3nZlcDbkk2Uz6a/k2/Z7D6hgSb4tUDo1GhLhNWw5XBTIoBfuTZ5d+TNiu3U1DXoLnqa0IwjWAmdZBnSI7E82VsNnLLiKzHUjPGfL2WvZBHyvKbOA88j5H+84TvtsiJb1h75L1zpjsLiSy6Oc/vlwegl1W+uN3pi6QnEqcrcJcgWl1ADGDqV0RVclI7H9ZHU+ka9+kPMvL1Z+o=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(7416014)(23010399003)(366016)(11063799006)(4143699003)(6133799003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026140227099003)(261022105027099003)(261026121527099003)(261021121427099003)(38070700021);DIR:OUT;SFP:1101;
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
 jhWuvDJNzN3ncENmG792CHa23dLJvfwBzlXRZ7QbEDUyueVD+vlw/JgR4dDmgBq9Ui8ygoSBQ78T1b6ekAqlgfs0ou/0oMS6ROohgJ/7egUViPbVDGeTY0T35W7QXVvkVmt8LIUFnwEuJA0b9yORpeOZwPAWE9bqO/nLO6ZljK5KmkMPvvni8eRSwjTGOSMQFKrcjqkxNnF4wsXX0a2eOxijLUM+MGQxemeJxak/kq17CwdzndxVSx5cdL3UryaQp/M8B1tVeItpy7T8iLEwYfwkolGydXh147GTEssDZB+IwMBxzgVKyImbPMsOW3lT2mb1wAJwADqk/R83hj9uUQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR08MB6527
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 DB3PEPF0000885E.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	5a7d34d6-99c4-4b1e-40f3-08df544884db
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|14060799003|376014|7416014|82310400026|35042699022|18002099003|22082099003|10067099003|56012099006|261102123227099003|261028144727099003|261026140227099003|261021121427099003|261022105027099003|261026121527099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	XGm0cICdBTkm3XdX7KJRgokDjyJsBX16QBZGq4ACm6vCNq2L5qkJZHJZUqD3vtksh4U/ugwIzev0HgavrGGBXyMjorMxzay2qz+uGzY+kgxD7RBM0za9+AfBlL7xFL8qCtu2kMZVsjqENmu0al68tASYadowXqDcLa/RYK0ap8/uuUZU+aAIW0CB+kMf7WyPNgxXthoHAUnorlSXfgVqy0SPxRNaN1lh6GGCd/K6RdGGbJSQFcLifUca50km19kI79axIjX2FuoVAv1yfljGx9Yy7ct3tEPSRPKc6hwoD0jqm7EQanTUvp6UYGscRf+uZ6I/UnYjCGXHmfGIqAr64iFay3B6IP0PiGsZsy48CiHiFlN0dw/jF7n1cpPruadTu3cHc0vAn8dVrqurk2GVwOm6Z01BknNv4y4ElhFFXbFos7CD9iRt69xw5pt0lT+Sr0V+AgLReT4Q6Z6ymbLbJoSvID60n4s9hXKJkJEz5IxedTQ6SDVpFlo9ztYjXdNRSrphk3lbjL3Cd2zSUGJuqWFKuwSLR/LtOvgnowFSkzaXo8Ml93X1qEhP2hjIvniIbHRDM2lM0TLf4IZZJBU46jfvwzfVrF6idizAVQAEYEPPTQtvCVPeQpO0RCx0cR9j7ld1LuLWtrrCcKoaSaD+orQqlJR91F+nfPW9FNqf64SV30aKR5RmC3TcIH94nzeH+V7H93rjLXcUOcM0vVjxUg==
X-Forefront-Antispam-Report:
	CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(14060799003)(376014)(7416014)(82310400026)(35042699022)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261021121427099003)(261022105027099003)(261026121527099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	EyP/pmR/E9zZxbVuPcNGttUNxGjJ3aD7mDzh2hKFQSYoE7DmFq3yjHGwIwpiCBmMHkUNZDCxZ7NuE2l2wwNWQHtpfvnoIO+94eM8F1XWP8WuNouZw56ywkaQPdNDsforoAdMOOLz5rJ4j4ut1ixPYa6qYIuQshl+DQXK3cFfOKLR8ZlY/AsB2rl5jcwVHzZFms8/FjcrzMS1bHaOOmugc6S6AIPmq0JBWA7v7JhUKsA1SdxqoghQrAytw2YW85Ik//LohkXNcJC/3miF6pVR3sulxXYoeVs0Mls6nyxesRWNwIoppecBhtzJZxFZKPxd2XQplXox2ySd6c4EvoQ03ysDzwTr5HJNkwDTU6wL9EQRGw8ymWqapZJ4vKRldrfVKqrVFZ4yIVh8CDHxHFT0HK3Ax1J9GGM7LMi84C3pzhBIlwQqsSYRTexLH9pZmbnU
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 09:58:11.1604
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b10eb4fd-1eaf-4d7b-b236-08df54489a47
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB3PEPF0000885E.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR08MB9367



> -----Original Message-----
[...]
> > I agree, the split between kvm_running_vcpu and __hyp_running_vcpu on
> > VHE isn't graceful. I couldn't find a cleaner option either without
> > changing the generic KVM_PRE_FAULT_MEMORY path or breaking userspace
> > setup ordering - as you noted, finalizing early can fail and would
> > also block configuring ID regs, vGIC, PMU, or SVE after pre-faulting
> > and before the first KVM_RUN.
>=20
> On the other hand, we have a unique opportunity to avoid the papering
> over the issue:
>=20
> - pre-faulting is brand new, and we can still break in as much as we
>   want (we can even take as long as we want to fix it if I disable it
>   upstream right now)
>=20
> - injecting an event is not something that makes sense much sense
>   without having the state configured. Even if an SError can be
>   injected in the non-NV case, an SEA absolutely depends on having
>   VBAR and such configured.
>=20
> Given that, pre-faulting and event injection before having defined the
> state is pretty stupid. So I'd really like to explore what it takes to
> get these two suckers to do an early init rather than making
> everything else even more fragile.
>=20
Agreed. Performing the one-time initialization before vcpu_load() in both
ioctls avoids partial loading altogether. It also ensures that
KVM_SET_VCPU_EVENTS evaluates exception routing against properly
initialized state.

I'll rework the series along these lines, separating the one-time
initialization tracking from vcpu->pid, and send v4 after testing.

___=A0
Best Regards,
Jia He (Justin)

