Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=40.107.162.27
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796605701;
	b=r/Y0wzyjCW0R0Y5peHK/RkuNytMFfo0F16A8QBjwt9ZimefHtqfh9/+ZnYHgOYbxooVX
	 RH40MS3B62c6SMONX1gEx09zeYxnEGqGqh1nuwBPPoCudheTazNAA6FrxqMnlPdaE1VSD
	 XfovkFhyWoc1YXyQRUPH/IqWguEHTRG2w39KHVcML42INzldjSh9Y1cJCfV4d5sodSzQ3
	 Ig0g5IxX2UXmTGqVa45RASE98mliMHDML7aIg8TG2vswCpnQhEvaL+/TeSZdwd6g5RcKK
	 KoXJWkrBow15iTdInhu2kSnPW3Tfpb4CsIAW2scnGL9or/gK4ymLnnIi9BMAFZVBE+A==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796605701;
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
	bh=mFP30Ib77DoOdIGTTG7rV67V5i6bN2QfzdYOap3Jiio=;
	b=hedx/j2S6QoXvUd6yK5ODZBkQAM4xIlFYo9t7lr1Ow0CP3engt1kw/pG8v8sMoFpMXrK
	 8m4kVnZ1f4Czq8N42lZMx0QzgF3eIVWfL1ITLH3LWjuGcTpYcdK7XWfK2AryKntzZd2xE
	 ihrgY57XEo0l1euBT0vfISIdFvXBK8+Q5vO2RvU6h7ASaZh8ZyVui/oKoLqc2N5aayxnh
	 gWV4mNgvEXvPgZm2x/QwHhRc4OKz182VWM6GnxX8h8XyGOQnShQrBPZxAIm+CSVzJGqf2
	 pWbks3mWJArQJiUNxLSa0aQV/hvjkTXRLeKHqKrFxsQ0TXmcNKmR1AQ474pPS9fheVA==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=lRkxf4G5;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=lRkxf4G5;
	arc=pass header.oldest-pass=2 smtp.remote-ip=40.107.162.27
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013027.outbound.protection.outlook.com [40.107.162.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 430C2606A321
	for <kvmarm@lists.linux.dev>; Mon,  7 Dec 2026 01:08:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 430C2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=lRkxf4G5;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=lRkxf4G5
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=A1vWmKTM2dNCptfhm1KMStv6tBboBT1HTchcqai7nc9VSIM+ZEs3h8+Bv4D/dj7jndN8DtvJ4axs7Do81REU1n10z7aczGoUaC02EoZHfDaxoymMIvD5D3dJ9Y5M2SIByC6bS9jXC8g2jXp9G266kDoSVqXe9eezPgn66M218xyZJ8fQXWcOlYIkQKloDm0aDVlT2BepzKf5JB0y2J7ELUbz3h3y6knUOrvo67OYvXs3FehxfyeTytnVV3ndbplCx14GODb/CA8yM/yuu90v7Xy49bhENCGxEBFKAySqpK5w929ILmMRQAP1dPC+5Ik1VeQRbqSqXekl2FTyUbXK2w==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mFP30Ib77DoOdIGTTG7rV67V5i6bN2QfzdYOap3Jiio=;
 b=dLRKxVJpNCw3o1SGnsg2FRW1uwA3m8yNMxMNLxglOmIynfIfSJKnx6PC/l1S/kacWJsHIXgvyKMjpCP21Ji1pLYl9DqD9BemZ+TB9tUIQbMnGTl2eBrDrBqTkXfE60EL92HcnUfLK6mvLHHThFDILLj5zuNvrT03YmfMHi0hZSvP+O3t+BhXq8l7e/nc/fS9Me+bc8TFi24oqo7qeffCOf0Yukowh133Zy+t37Q7uZ4+bMrLeiRtCky8T3VVKDE942pGstsnlBjFDCpD+Y7fc8h+PZ6lepLvsfsAZMriVaLy4EobodC1YqZNWFRmKNGQJchr7dyYZXecnCY5kMGHhw==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=kernel.org smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mFP30Ib77DoOdIGTTG7rV67V5i6bN2QfzdYOap3Jiio=;
 b=lRkxf4G5CBhr2IDVgPnNfLApXH2J9/b4mNd8jdI/ovV0t9zLxUdXpV7BcfMoT0VSqR35+tDHTW31Tb+4Rtb8bkr+dGVUYW9EkV9TC3uixXf0wEB+/tEy3ppDwWv7Z7Hn9Y67Q3xEnkYXvQEekr2y05lXbMS0TFno/ejrKQujzsY=
Received: from DU6P191CA0043.EURP191.PROD.OUTLOOK.COM (2603:10a6:10:53f::29)
 by GV2PR08MB11562.eurprd08.prod.outlook.com (2603:10a6:150:2d6::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 01:08:10 +0000
Received: from MAD0EPF000008BB.eurprd04.prod.outlook.com
 (2603:10a6:10:53f:cafe::58) by DU6P191CA0043.outlook.office365.com
 (2603:10a6:10:53f::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 01:08:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 MAD0EPF000008BB.mail.protection.outlook.com (10.167.241.170) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Mon, 7 Dec 2026 01:08:09 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jBXDiqIQIS7H0jBudxbZ8frFxa0AQBP0jqZCWgn6xcLCh3k8w3uKQ0Sr2AucMynpLGU/ZHz63QsXX6DE+v/g+Kt2feiYZ+SOLy/osrjJzB7S3eIzqqA3U6fG+sqBjU0vbgLajPQmnm5nq+DovfKT1po733lt/6cIl5zQsJ12p95aRIggTPCijZ4eySS+AGsyR+AiL8A0NTwerTq0F1w7oRpMrk2a0BvaJi3P8KdWm8eXMRJ64gHhnhfIR6Z3cMKd1auKX726mQSFhiys6SeeYiPtPFDi7H0KsM06AORlpxf+h/LJMUMV9rSl4WPMmYYLsat5PjVYwhweNFaSHfCzKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mFP30Ib77DoOdIGTTG7rV67V5i6bN2QfzdYOap3Jiio=;
 b=KXRCk2mi5Lco5GmDN5dI4j/GdDG4pr4vqSb1nh6pqKdo+A7nA18bu9OfXZuei3xi+c2IgqiZnggLrlyUqSeYqLZb0IpvBPXtHwuRxrhOqjCLy6aBjUoPPWSDd1l2HLwgRyMizM1/HGlCNlkv3dXg786nrsV0GwlAi18GrxEldC2jBgutoaQKx05ESHmfkOoYKgS2xP6ENboeR/6hg3Zvrp/KwfvlsTJCtjSoZzHv0Roy4KazhMPcGerQMCldwOGJo3numiriKw5KZUYFk3A5oscoXkZXFROxEqze5EjZRQUN3EFzTqGg42UyPo9EYGPWcMJhHgT96G2+z4ggIZBBlg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mFP30Ib77DoOdIGTTG7rV67V5i6bN2QfzdYOap3Jiio=;
 b=lRkxf4G5CBhr2IDVgPnNfLApXH2J9/b4mNd8jdI/ovV0t9zLxUdXpV7BcfMoT0VSqR35+tDHTW31Tb+4Rtb8bkr+dGVUYW9EkV9TC3uixXf0wEB+/tEy3ppDwWv7Z7Hn9Y67Q3xEnkYXvQEekr2y05lXbMS0TFno/ejrKQujzsY=
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com (2603:10a6:20b:605::22)
 by AS8PR08MB10099.eurprd08.prod.outlook.com (2603:10a6:20b:628::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 01:07:34 +0000
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155]) by AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 01:07:33 +0000
From: Justin He <Justin.He@arm.com>
To: Wei Lin Chang <WeiLin.Chang@arm.com>, Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>
CC: nd <nd@arm.com>, Joey Gouly <Joey.Gouly@arm.com>, Steffen Eiden
	<seiden@linux.ibm.com>, Suzuki Poulose <Suzuki.Poulose@arm.com>, Zenghui Yu
	<yuzenghui@huawei.com>, Catalin Marinas <Catalin.Marinas@arm.com>, Will
 Deacon <will@kernel.org>, Mark Rutland <Mark.Rutland@arm.com>, Paolo Bonzini
	<pbonzini@redhat.com>, Sean Christopherson <seanjc@google.com>, Shuah Khan
	<shuah@kernel.org>, Sascha Bischoff <Sascha.Bischoff@arm.com>, Lorenzo
 Stoakes <ljs@kernel.org>, Dan Carpenter <dan@pereq.eu>, Yao Yuan
	<yaoyuan@linux.alibaba.com>, "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "kvmarm@lists.linux.dev"
	<kvmarm@lists.linux.dev>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"linux-kselftest@vger.kernel.org" <linux-kselftest@vger.kernel.org>
Subject: RE: [PATCH v3 1/2] KVM: arm64: Don't load hardware vCPU state before
 first run
Thread-Topic: [PATCH v3 1/2] KVM: arm64: Don't load hardware vCPU state before
 first run
Thread-Index: AQHdhS+BaJAP6lA8vUysGv7ZrhXRZrdQr8sAgAAPb8A=
Date: Mon, 7 Dec 2026 01:07:33 +0000
Message-ID:
 <AS2PR08MB97865C5B146B6474A85C7CD4F7572@AS2PR08MB9786.eurprd08.prod.outlook.com>
References: <20261206031105.497206-1-justin.he@arm.com>
 <20261206031105.497206-2-justin.he@arm.com>
 <oqqh3xwyszpkern4hrpvrl6ydcl2c7sncito4p3c27smv5wvis@547m3aowjrbi>
In-Reply-To: <oqqh3xwyszpkern4hrpvrl6ydcl2c7sncito4p3c27smv5wvis@547m3aowjrbi>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic:
	AS2PR08MB9786:EE_|AS8PR08MB10099:EE_|MAD0EPF000008BB:EE_|GV2PR08MB11562:EE_
X-MS-Office365-Filtering-Correlation-Id: 78a55596-beca-472f-0378-08df53fe8f35
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|7416014|23010399003|366016|376014|1800799024|5023799004|11063799006|4143699003|6133799003|261009223027099003|261021121427099003|18002099003|22082099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261022075727099003|261022105027099003|261028144727099003|10067099003|38070700021;
X-Microsoft-Antispam-Message-Info-Original:
 vidwtm1Zphun6B4vo790ibppNe3CaF/MSg4ZLZvP8mcqLxmIVZLj51xZa7EfgAFAeYJ69+AS1zuISgVUUkBHbvfeTMKjGqimUBf4vn9ILYH2soB94sMACc4aL4tQYU3M1eTm6iyvlX1T04jQgTIZElGDkT1dyXcPOQ50ZdbABwJl9Iok28R7pzAsCU/CYabe8H2NIBbRyJJZtgZk45l2qRqUjVtmYf3l1+WIwZjuZMA4mkX1uXTyyodHHeLR7Gk6NtF4tnk6StkZDodWoSeudFtHpQFipkBuwT21gQv4kQAn4NpsdSwyidoODQAkT+gjTUPo22Xbw+D3Xbr5I9ElY6fJ/BhMJc1VVlv0wC4VOFePcs4LH4sZsyCaYasFwCqg2uQ77KUJ0pp89T3J6yRuWjQTV4KoWPL7cmkps+H3SMjdDL0ZShkIdlMVe3bZvIEQ88oagxnyym0cMd+MESP6VM3hnqkxuk2lp297yzcDiYkm/Yy96QuhJzOZk1pQ3LaK9nRUR2TKz+gMKLyBf+gN0+fwMQwIJrkywhtKrvOMeeNZMqtp15nAvo5BfW9/wVmzx6Vz8RqltXSGW7JcFdKEFpMWTb+Y3ABOMQ1biIGf29B5B8NNkK5sZo47PN15iJZK/5oadnbU4QosratGDDtSSHR4eY0H6S3ZtszxSj33ibtsFq2PbZdx6F6KdcNl2H571SkMzHRQQpaS2Edi3ZKYD0/SOzclrcanADvuWHP1zX8=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS2PR08MB9786.eurprd08.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(366016)(376014)(1800799024)(5023799004)(11063799006)(4143699003)(6133799003)(261009223027099003)(261021121427099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003)(261028144727099003)(10067099003)(38070700021);DIR:OUT;SFP:1101;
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
 USeOwkZ5a6rjLBdF+EN9DZ+oz2metCs9cFSkCWPKKdShYOBy/S+BEvosQWzicC7adFtF61nf8WLLOB5DUor+ImuHE66X1Gh3QXm/i4QZlWB5PTIX9fjEzIN7F34l6OndFjZuCpigliimYdpGb8zgzAhH9IkMI76UWTa03bIJzrJMS9M0xTgTrWViX6O5afF7OS8QMFd4/Npyw75oebMSIoCXv+MNTzk86NloX//UI4nz1AYv+njh2P6NTMW1V1ROqxD+tFWhodZKO9lTLl7fBIys7tv6sUtYBcW4tzmFcmDRHEKpEw3UjPEGjwYTFreWJoK5wcfzU9F4h+1niDrAAA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR08MB10099
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 MAD0EPF000008BB.eurprd04.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	9757971a-4ca3-4ca2-2fbb-08df53fe7993
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|14060799003|35042699022|36860700016|82310400026|376014|7416014|23010399003|18002099003|22082099003|10067099003|261102123227099003|56012099006|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|261021121427099003|261009223027099003|11063799006|5023799004|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	7Fn5ajYukeeOe22tMHKL+wxhnw4IckO+FigTfPOhPmDRrAmJLoSgpn4DVCOfulPDYRZf2N/5IU53qQ4uFkv7n9HvK5bSmRooqRroXzssZa1rF4I5Zi/MmUMdguVN+vQRbRjHoCfyw7vFNJ5bkd5zZ7vL7SVG+l9sdL4rKhWVSK5GMgqMJzo/CHMyAmyp8RGvS4RQZlo95Wqk1EOJdGDZPTtKgzzLdkAtwJuH6UI642yqjYvJYKvEzQdjLrO+jnwBJllOBlJVOfR8HAwBVwf7Tcy15eCcV3WgNBSc3jrknEv32oZZwHYjL1Wnv55ghFRdYunj/+Sn60Dnm0NpdonDucpkO92z/CSHQGmpGr6e8nVsGqrJsvlbk56N4ia5EAaBMnmAa6APPV01f1cKPzkQh74VJNrkwD0aaJQ8KGl0LC91RM4tQGtrP1NPwbtciU9n1f0+AisjMM5aTZH7I1jCkHB+fhxhe4LdRybqEhlYsMGBDHhMHbcbDhP7p5lKByXUQdg3ogeISo2veWsSpZWHwB5nVmmFj9m6SwbKqKNQq5XrvhW2jgj1m0Ilgk0oyzdWQ2/ewjKkmwOOyiiRdhi2v/ZScwIQi+kUhrh0rIqB9nfu70lQ7+6yTAVI/yDkpDLpweSmL0Tt4JRYkQO9R6yKlvOGW8aTqT/PLXdr+8xDR/bcoBGb0hSAmyqdBJ/NNVEp8/5LKcuEZ9HwUBvTjnQagA==
X-Forefront-Antispam-Report:
	CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(14060799003)(35042699022)(36860700016)(82310400026)(376014)(7416014)(23010399003)(18002099003)(22082099003)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261021121427099003)(261009223027099003)(11063799006)(5023799004)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	b2SH7wdzHgO6koJemnzjoyaADY/2kr3UQ5mbRuqibZ3wdK2Ao8b/wIaeKItJ0UPMAH+Vdg5hKw1mdXRfbs4Fqb4Yc+/D/LDZetmI9P26iY8x/72Eobnk2p9qOYbjDur+YH1Z8O1FxV/PvaqWi/M8qmeE84D3imit0YCnNvVApR0tvm5QMruhe+HbYLKuMcngsLy+ixrgxZf3pSJK7U8L4iGrt0b/z7aMKXfhid8YGVDlWUbwsAQzScN/uFrI16P1aJa08HvetwsvESKiK2rKB+otiMk6HUC9mFAEmf26EPOc2w/YcuKaRdVMwp6EnIo3TxJZY1c+oWsC3K6fJvqBEMgwlO0gJ4+eazacsZtROWwz+eyMVonZb56zv7DsBHAn6QptjUP79jkk1Q1gNNXPCN3h9mofH1hGnBxfXOIJUiVwu9V+iM4EigrLMyydQv6J
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 01:08:09.6929
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 78a55596-beca-472f-0378-08df53fe8f35
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MAD0EPF000008BB.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR08MB11562

Hi Wei-Lin,

Thanks for taking a look.

> -----Original Message-----
> From: Wei-Lin Chang <weilin.chang@arm.com>
> Sent: Monday, December 7, 2026 7:54 AM
> To: Justin He <Justin.He@arm.com>; Marc Zyngier <maz@kernel.org>; Oliver
> Upton <oupton@kernel.org>; Fuad Tabba <fuad.tabba@linux.dev>
> Cc: nd <nd@arm.com>; Joey Gouly <Joey.Gouly@arm.com>; Steffen Eiden
> <seiden@linux.ibm.com>; Suzuki Poulose <Suzuki.Poulose@arm.com>;
> Zenghui Yu <yuzenghui@huawei.com>; Catalin Marinas
> <Catalin.Marinas@arm.com>; Will Deacon <will@kernel.org>; Mark Rutland
> <Mark.Rutland@arm.com>; Paolo Bonzini <pbonzini@redhat.com>; Sean
> Christopherson <seanjc@google.com>; Shuah Khan <shuah@kernel.org>;
> Sascha Bischoff <Sascha.Bischoff@arm.com>; Lorenzo Stoakes
> <ljs@kernel.org>; Dan Carpenter <dan@pereq.eu>; Yao Yuan
> <yaoyuan@linux.alibaba.com>; linux-arm-kernel@lists.infradead.org;
> kvmarm@lists.linux.dev; linux-kernel@vger.kernel.org; kvm@vger.kernel.org=
;
> linux-kselftest@vger.kernel.org
> Subject: Re: [PATCH v3 1/2] KVM: arm64: Don't load hardware vCPU state
> before first run
>=20
> On Sun, Dec 06, 2026 at 03:11:04AM +0000, Jia He wrote:
> > KVM_PRE_FAULT_MEMORY and KVM_SET_VCPU_EVENTS call vcpu_load()
> before
> > the first KVM_RUN, whereas arm64 only initialises sysreg_masks, trap
> > configuration, vncr_tlb and nested vGIC state on the first KVM_RUN in
> > kvm_arch_vcpu_run_pid_change().
> >
> > Running the full vcpu_load() path early reads unsanitised guest sysregs
> > and touches uninitialised nested state. For instance, if userspace
> > clears ID_AA64MMFR4_EL1.NV_frac to 0 (so vncr_tlb is never allocated),
> > sets HCR_EL2.NV=3D1 at EL1 and calls either ioctl, kvm_vcpu_load_hw_mmu=
()
> > queues KVM_REQ_MAP_L1_VNCR_EL2. The first KVM_RUN then
> dereferences a
> > NULL vncr_tlb in kvm_map_l1_vncr() with preemption disabled and
> > kvm->mmu_lock held for read:
> >
> >   [   73.636014] Unable to handle kernel NULL pointer dereference at vi=
rtual
> address 0000000000000078
> >   [   73.801972] pc : kvm_map_l1_vncr+0x48/0x2d0
> >   [   73.884820] Call trace:
> >   [   73.887253]  kvm_map_l1_vncr+0x48/0x2d0 (P)
> >   [   73.891422]  check_nested_vcpu_requests+0xb8/0x168
> >   [   73.896200]  check_vcpu_requests+0x2a0/0x428
> >   [   73.900458]  kvm_arch_vcpu_ioctl_run+0x2d8/0x6d8
> >   [   73.905062]  kvm_vcpu_ioctl+0x388/0xaf0
> >
> > Neither ioctl needs hardware vCPU state loaded before the first run.
> > kvm_arch_vcpu_pre_fault_memory() only populates &kvm->arch.mmu and
> only
> > needs generic vcpu_load() to set kvm_running_vcpu for dirty-ring
> > tracking. KVM_SET_VCPU_EVENTS has nothing to put before the first run,
> > and the first KVM_RUN loads the updated state.
> >
> > Skip the arch vcpu_load()/vcpu_put() callbacks until vcpu_has_run_once(=
)
> > is true. In KVM_RUN, vcpu->pid is set under vcpu->mutex after
> > kvm_arch_vcpu_run_pid_change() succeeds and before vcpu_load(). Also
> > skip kvm_pmu_nested_transition() before the first run, otherwise
> > KVM_SET_VCPU_EVENTS injecting a nested exception calls
> > kvm_vcpu_pmu_restore_guest() while kvm_arch_vcpu_put() skips
> > kvm_vcpu_pmu_restore_host(), leaking VHE PMU EL0 counter filtering.
> >
> > With kvm_running_vcpu now set without VHE state on the CPU, an MMU
> > notifier triggered during pre-faulting (e.g. by concurrent or direct
> > reclaim) for another stage-2 MMU would cause VHE enter_vmid_context()/
> > exit_vmid_context() to save and load vcpu->arch.hw_mmu even though it
> > was never loaded. Use host_ctxt->__hyp_running_vcpu instead, matching
> > nVHE.
> >
> > Fixes: 34cfa9b3af17 ("KVM: arm64: Implement KVM_PRE_FAULT_MEMORY")
> > Fixes: 5651590be08a ("KVM: arm64: Load the vcpu in
> KVM_SET_VCPU_EVENTS")
> > Signed-off-by: Jia He <justin.he@arm.com>
>=20
> [following v1's discussion]
> Just sharing:
> I don't really like this partial loading, e.g.
> kvm_running_vcpu !=3D __hyp_running_vcpu does not look clean to me, but I
> struggle to find another way. I was thinking we could finalize the vCPU
> before the vcpu_load()s in the two ioctls but that doesn't seem to work
> as it gets hacky and affects API (because finalization can fail).

I agree, the split between kvm_running_vcpu and __hyp_running_vcpu on
VHE isn't graceful. I couldn't find a cleaner option either without
changing the generic KVM_PRE_FAULT_MEMORY path or breaking userspace
setup ordering - as you noted, finalizing early can fail and would
also block configuring ID regs, vGIC, PMU, or SVE after pre-faulting
and before the first KVM_RUN.

I audited the other kvm_get_running_vcpu() callers under arch/arm64/kvm/
and virt/kvm/, and VHE enter_vmid_context() was the only one assuming
the hardware context is loaded on the CPU, so switching it to
__hyp_running_vcpu (matching nVHE) seemed like the least intrusive way
to keep things consistent.

___=A0
Best Regards,
Jia He (Justin)

