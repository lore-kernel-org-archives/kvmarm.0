Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.83.65
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796688015;
	b=QstIp1zchul9NkyR9aZzZm6fC3eaSF7S0PfK9jTEc5IUaqet+l1dqV+gDQtGTLEZi3bd
	 B+ZAHR/zorsm4jqefdk424nzwlQM4rX8DlARylq4iZJSMiPCf5hdnkk8yo5HO8ASvPTIi
	 /Q1+M+ydPgMPeAOVInm0K9Xx0nDoFBRrV36lYF0c6Dyt+2TiF9q0hjsJ/kWJqvKOpes5p
	 mQ63FT5Ojy2DnViD6BYdVey3Mu9NpU8yKBo3tdyT63QS9O1z82m3nthiDhhkEMByV75C+
	 awfx72V1HtRagtjmgh8o/EqhyyX3RV4T4mqZpvQ0C1qlHUAulsTtWKBBR+t+KUMLAPw==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796688015;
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
	bh=o0FYw8hr/UclTwKSGWsCEEE52wJendQk9IBAnUL8UCY=;
	b=FHR5/3JJYFCIDBNv5uI9oF0BxHlR3RgkSoj9fJkpkKzTWlTd46JOA9PiHOuTzohJEMD4
	 kgziwIj5KGFQKPcYCzffiq5U7ysI4jaH+cs0B3fM5sV/+CDJ/FPPdh4goXoekvAamqmq1
	 PDqhjbD2KgsjIf52zWt6g7ZMcpY/FXs/hnt1oIuJ6qa4HLZTyT/p4i5PVOAGI1qhzxQh6
	 bw2KvwQcDnewDO3eiNNc8+b3weT1J4QIMcB3emNElervev3GqdKLI9SBBwFJ6smu66Mqg
	 15xE6yddiwSdCpBcFElWZ3eKv0Wh7z9NAAxYobvK4+KEipXGZ47x2Mh6/JskkAqRTmA==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=ffEXmxrr;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=ffEXmxrr;
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.83.65
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013065.outbound.protection.outlook.com [52.101.83.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5624A606A330
	for <kvmarm@lists.linux.dev>; Tue,  8 Dec 2026 00:00:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5624A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=ffEXmxrr;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=ffEXmxrr
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=QKOL6pGZboYkPcWUpDPiJA29ae++24MddkYCirAeM1X11c9fuN0EN9SI6C6kW7oIanIMFEbmUhgEHKJM7HxwPwgomIIsUor3a6EXDctia4mzYo/UyKNQ+9gd87HNUmp820ay/Pntjjwp1Mo90FoTJ4aX1vl02IRkviXDrJ6Q8kaMijWDB/I+cL5aCDDyrzv9RrWsvrSzfeRDYpRl0sXzSR7vxGl56hfD6O9ZGvF1XnU2ur49jN3/Nf68bMtGxpfe7qTcXQz0WTWchtU8r4q46xIMzJHYCLZPk0i94Xctde3IJ3bZ2N74SVsQ/fp2DsbCbfBdZ4n85pxILQczAo0rFg==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=o0FYw8hr/UclTwKSGWsCEEE52wJendQk9IBAnUL8UCY=;
 b=C1b4jkO8OjpE60IgHZac29Yi0tWzMddN5Cd4f5Eu1EvvhGefv4eLUmLj/WHldP0xkudfJ7zre/w/xSgrq5Iqej+b3gv6j5wzwC1oMp7ItlVcJ7i6yo6zSsp4Kne+m1Bz7Ct869jV2kRyIorcaNas4jwjUwJJzOk4Y6Xu0/dsB63TPFXbLStk7yoK8VMY2NmYvwDkaoGec9fxKuc6N+Flzng9HSI4e3hZBTMURXU/gB0dI6XM+jLuC48NSyErWP6I4eaLMFhJPz5br/Oln+N0pmhrgeocaQHLaHjGbYm88SCkfEZmFrbC+Y6WvgLF/mfCC9dHe+RT/TqNz/uVxrIHIw==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=kernel.org smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=o0FYw8hr/UclTwKSGWsCEEE52wJendQk9IBAnUL8UCY=;
 b=ffEXmxrrywLroi4cyhyBsNfrniYxLdBE1SfP2XkhNxHnnYhjMN1L/6eAi2OyxIjqSlh9fpu+Pol6rGmQcUdCyb0++4MV7mzJkvdn61hkhGnkg8UztrjnlaWiNbfWQg0+9QL5UHP1rT6I0wVEJ4+U49mM1HNACggKqIxz2vATRJw=
Received: from MA4P292CA0014.ESPP292.PROD.OUTLOOK.COM (2603:10a6:250:2d::7) by
 AS8PR08MB9816.eurprd08.prod.outlook.com (2603:10a6:20b:613::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 00:00:06 +0000
Received: from MAD0EPF000008B2.eurprd04.prod.outlook.com
 (2603:10a6:250:2d:cafe::3f) by MA4P292CA0014.outlook.office365.com
 (2603:10a6:250:2d::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Tue, 8
 Dec 2026 00:00:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 MAD0EPF000008B2.mail.protection.outlook.com (10.167.241.134) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.3
 via Frontend Transport; Tue, 8 Dec 2026 00:00:05 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mQn0dgn2Z/CdgPyrj/JFfvOYcpu4+jdF6wIpCqXqt6iPN6VRwuoQxy+jesneljPhB4PoEXmp1ZwbDnx0zvHPy45IgmRS9uyuBXWysQLD5h+ySc5pBXLb1kBffHBaha2wxTnuH+S/Whw9Ve0sjBmmesMnlohxq4GU3EuvdCIM3bUG4nhZCBVooPeVfoRQ5r3lb8deoPFi8T/09XoHq14UgiTr6PELngQAPhTOu+YwV4OPQDRoQmN73LwLGHF6FTCzGSMtP9KGl3ShJNQ+7pxtzjHxM63FnpgJqvdAbhYUBYXmlnykzU0kDEvusekUSpqB9mZNjY+ipD1NWYEIIZP9hA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=o0FYw8hr/UclTwKSGWsCEEE52wJendQk9IBAnUL8UCY=;
 b=MPrJMPDm+AbXxTUrC3++9IJkllfSWCwRyrP/0lKrSOyCcMRLKjI+HlUYSqDcGLO3yCi+c6HvCbEMVxAuxHeu4gEUIWhi++HnASWht/DbSQ2V1aZmCsuDzuuQCxSTuwQ7I0fydZFkEKkTc+9fuSg1GhwGgk372Lv3jMzYWu+GhARadkZFShsdhjSj9Cif0gOPDmXR4dI9170CXHdMemtBHNLTWvBxJqEeP8kWKfmRlJdGCEKnTj983PTsXJ+AgkMjLUQS/eIJeynYCqjlRlAr4W3S701BJYoIMjRsEuWXr9NJu8H3aFWieSgpbNHL+vzWl/qbzf3KfMmyFGa1G0UdLg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=o0FYw8hr/UclTwKSGWsCEEE52wJendQk9IBAnUL8UCY=;
 b=ffEXmxrrywLroi4cyhyBsNfrniYxLdBE1SfP2XkhNxHnnYhjMN1L/6eAi2OyxIjqSlh9fpu+Pol6rGmQcUdCyb0++4MV7mzJkvdn61hkhGnkg8UztrjnlaWiNbfWQg0+9QL5UHP1rT6I0wVEJ4+U49mM1HNACggKqIxz2vATRJw=
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com (2603:10a6:20b:605::22)
 by PR3PR08MB5660.eurprd08.prod.outlook.com with HTTP via P2P; Mon, 7 Dec 2026
 23:59:27 +0000
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155]) by AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 23:59:26 +0000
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
	"linux-kselftest@vger.kernel.org" <linux-kselftest@vger.kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: RE: [PATCH v4 1/3] KVM: arm64: Initialise vCPU state before
 vcpu_load() in KVM_SET_VCPU_EVENTS
Thread-Topic: [PATCH v4 1/3] KVM: arm64: Initialise vCPU state before
 vcpu_load() in KVM_SET_VCPU_EVENTS
Thread-Index: AQHdhldb4xj4sfE8OEmhms/NjFbJTLdSJ06AgAAZKjA=
Date: Mon, 7 Dec 2026 23:59:26 +0000
Message-ID:
 <AS2PR08MB978620822278F7DA37F6EBE8F7572@AS2PR08MB9786.eurprd08.prod.outlook.com>
References: <20261207142851.3709151-1-justin.he@arm.com>
 <20261207142851.3709151-2-justin.he@arm.com>
 <afsrpuxcn2s2q3to4dlrrp54ecq5tcn43qdidrpovwsd4lvbvp@6z7gtrerpnpf>
In-Reply-To: <afsrpuxcn2s2q3to4dlrrp54ecq5tcn43qdidrpovwsd4lvbvp@6z7gtrerpnpf>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic:
	AS2PR08MB9786:EE_|PR3PR08MB5660:EE_|MAD0EPF000008B2:EE_|AS8PR08MB9816:EE_
client-request-id: a3d0acc1-5454-4637-b0ce-d7d531eadb65
request-id: b4240ea9-8ec4-4575-f287-08df54be2014
X-MS-Office365-Filtering-Correlation-Id: df56fd74-bdf8-459e-e51c-08df54be3744
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|1800799024|10070799003|366016|23010399003|7416014|376014|18002099003|22082099003|38070700021|10067099003|261102124527099003|56012099006|261102123227099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|261022075727099003|261021121427099003|261009223027099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info-Original:
 JJs2aFIlI+wNuG/yYUoF4dLiAuodePZJMKgdkt/LdOo8Ol13H6MQ/R22CIMQC5Jj0FrHY27FMEQVZit93hR3hdkTPY9tS9R23owogSKqVzPLUb3F49H/Fq7xwBpFOf/3+9nv3yVZPvQL+Yma00W9Rhh86gzoHElYccyvyBUkfYeAeEzWJiyC7mNnF5LTuTQVORuf/ST0mMUMBlylxzgRPJX/VqTU38ky0FeA3bkdyk8OEzbhHUQwNxJ+qHe+hTAUoRmpMlzZ6OZWjIfnBpPYglIBzsp3u3Yu6Zj5ikgi3m3BeWkBRGdJjm/NQAo7151kIyIpZj3NIi4vQzmnhQcuLjRZHAJlgo6XOiHO7+Fi8eyEKCXwGqGsWJE9O3S6q/0yn6Ku/kQIBZTA3rbkrk30xnvjOi6gDqAYj43/UFRwBShR3EiX9AVoPwK5kvWimVhjYV3SCiZA/Kdw9fE3WTUfJm87vw+uenysTR8FTMsYRGPCnjc4mW582RLrZIjRFJZ79KtcDgwDt5MbOaJxjPthnGUvmz74P6oE0DKb0drpTt4z/FSa2uHhkrdRTBWYHCejjUbCHKtMprvXYvW7aepaLYDrIgNCeyrOUt22hVGG1U5FvtZwCqD9oZrg70vx8Vj3yXJzIQuldr2PmpEZ9KlO4UomLVHIh9eZpRdSaXWKeo33BfhVUUNf6PSFKLC3lsXjOROo8pA99MeZseuIc10fffGkz18Sg3wsPNx3HUnlQTE=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(10070799003)(366016)(23010399003)(7416014)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261102124527099003)(56012099006)(261102123227099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022075727099003)(261021121427099003)(261009223027099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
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
 Ah74+d+bLXogxkk3y0ly+VByDVwIyFkfPDLFMUecXXA77QfviBkBQQd7CSOKoKSA58Xo5Rg2VgkaBrFOJg9pWykvvFWxngisZWW//16sBMxnXazmKXsThPRFNo1VxdcrPjF0+oyaa/WtNShqvPS+2r1c9Q5QAmHmTazOTTtSaHbVLjk0EFbk6JzKJVncWl9aJ9VZX4JAYd6qsJyhxUGL1uAswg8TMHl7fP4PiYFvXQxcOUuVccdEwBTiwg9PriNvTPn4qYChhsZ8kk2VkCisubk1C5hORjrr7cG7efaXAmiq89AkIOVO3MsgkoEsOe0h3GlMwSrR/8/qMVWi6aaGtQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PR3PR08MB5660
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 MAD0EPF000008B2.eurprd04.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	b4240ea9-8ec4-4575-f287-08df54be2014
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|82310400026|23010399003|35042699022|1800799024|36860700016|14060799003|4143699003|11063799006|6133799003|261009223027099003|261021121427099003|18002099003|22082099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261102124527099003|261022105027099003|261022075727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	rsHqZsJjZZ8kFdaiqyx4/l2/TGOQunPaWtn6LqTjsytXONJQDc6sYITNPNy/IxvHPAKVcx2AVy+Jk1l05Nidx63AYAxFhlm+625++VwM98Xn3Xy3TUseXs+F7A/+r6YqUhqcFAd4KFtGo0pWSxJjP/Xi+Oso8wGgQogWgLwSBLpBe3ZAqUwOmT9hT5n92PummpPXUjJHTNil5M0iFlb4oIKA+ght7o9yGFwFjgmkYD7IxUA9FfEBKq/3nrXadLg2X+ZwHkIHkvddzosvofxyLO4yGGzlpR8lKapKJEyJXEHQqG9DDVqW4ZVeNYz6m55z3oWm5LXsD1QwOb6WEV7j37JZxXwuTyy63h+bG89xrwiDTmY0LQekNvsHvOQqlPo+IZnQUM9YvZj9mX1Ez7IhfVg00S+wBsn6C0vRHq3ByDJxmnOgNbc26GT8gvb3JUXbc0lLO+cobV/jf3fuOA9GMvb8+h7cfdV7TlYldFdXTlBUGbSLlzkIwkGfONXO1652CbX7G7lpimIQk48XeGEGoybEYCFTqfCxyasBUy3mS6bBWhqSA3M6SpMIY+K0ZPG/YljN6HSp5DqLKmdH/6IvVR/iXgmMiT73qrUDMoCjrJbS0tbgqJ5gl1ozjgxcVv1sS/Yq6kRZMpgXNm/5HnMyH+4jMRYYbMliD5p4es/YHW/DcdB5EnwK/oQU7ta4mZhVn2dCsa73A0cv+LmKaz4RVw==
X-Forefront-Antispam-Report:
	CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(82310400026)(23010399003)(35042699022)(1800799024)(36860700016)(14060799003)(4143699003)(11063799006)(6133799003)(261009223027099003)(261021121427099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261102124527099003)(261022105027099003)(261022075727099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	W3FfGzDei4dsP2jhaKZh03VLKYN941UhVybFRFH8ez5aq2lZZhS7PwYkuYICKCzC/e7uU08+kObOy4Xt8gemtTD2N/BQiQzL6WuCnF83QyNCDnxaAifsOeRWozrZjf34FUgmzqYUWor6CpC6pg1+NIS5oDJVt8E83buHfJ7f5UG23SQphU1DxRAOAnL77Dq85uLy3W0xpC17Vr+sNps/YyqInm0syrVYgj3sDGXNiKoU+sVcakD7J2h7l9voQRh7Ia4U8QaTkLf3u3MmQ2zk0F3dPTCIsA9pzfZZDmInudTAwdaKLlORV6mRH7nL8WftCPrq8yYgKdXRlSg2dxg+w1zsWs47fVvjTvvKgkCv0SEnWIvJ5SSLjNLNQ5Jo1NnTsYNpGs+Vvma4uyOd+kmAONGuKAHVqq+xFHOxETVBj+C4lL7Lp6OUt5hxB787bjJv
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 00:00:05.6071
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: df56fd74-bdf8-459e-e51c-08df54be3744
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MAD0EPF000008B2.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR08MB9816

Hi Wei-Lin,

> -----Original Message-----
[...]
> Subject: Re: [PATCH v4 1/3] KVM: arm64: Initialise vCPU state before
> vcpu_load() in KVM_SET_VCPU_EVENTS
>=20
> On Mon, Dec 07, 2026 at 02:28:49PM +0000, Jia He wrote:
> > KVM_SET_VCPU_EVENTS calls vcpu_load() before the first KVM_RUN,
> whereas
> > arm64 only initialises sysreg_masks, trap configuration, vncr_tlb,
> > nested vGIC state, timers and PMU on the first KVM_RUN in
> > kvm_arch_vcpu_run_pid_change().
> >
> > Running vcpu_load() before then reads unsanitised guest sysregs and
> > touches uninitialised nested state. For instance, if userspace clears
> > ID_AA64MMFR4_EL1.NV_frac to 0 (so vncr_tlb is never allocated), sets
> > HCR_EL2.NV=3D1 at EL1 and calls KVM_SET_VCPU_EVENTS,
> > kvm_vcpu_load_hw_mmu() queues KVM_REQ_MAP_L1_VNCR_EL2. The first
> > KVM_RUN then dereferences a NULL vncr_tlb in kvm_map_l1_vncr() with
> > preemption disabled and kvm->mmu_lock held for read:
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
> > In addition, for nested vCPUs, KVM_SET_VCPU_EVENTS evaluates exception
> > routing against unfinalised sysreg masks if called before the first run=
.
> >
> > Extract the one-time initialisation from kvm_arch_vcpu_run_pid_change()
> > into kvm_vcpu_first_run_init(), tracked by a dedicated
> VCPU_HAS_RUN_ONCE
> > flag rather than vcpu->pid (which is only set by KVM_RUN). All existing
> > vcpu_has_run_once() users check whether this one-time initialisation ha=
s
> > completed rather than relying on vcpu->pid.
> >
> > In __kvm_arm_vcpu_set_events(), return 0 early when no exception is
> > pending, validate the input before running the one-time init, and only
> > run kvm_vcpu_first_run_init() and vcpu_load()/vcpu_put() for NV vCPUs.
> > Non-NV event injection does not switch EL1/EL2 contexts or need loaded
> > hardware state; for protected VMs, running kvm_vcpu_first_run_init()
> > early would call pkvm_create_hyp_vcpu() and make pkvm_filter_vcpu_ioctl=
()
> > reject subsequent
> KVM_SET_ONE_REG/KVM_GET_ONE_REG/KVM_ARM_VCPU_INIT
> > calls with -EPERM.
>=20
> Given that injecting an event is not something that makes much sense
> without having the state configured, how about we do the first run init
> and load/put both unconditionally? I'd say do it outside of
> __kvm_arm_vcpu_set_events().
>=20
> This avoids all of the changes in __kvm_arm_vcpu_set_events() and makes
> the change simpler.
>=20

That would be simpler, but unconditional initialisation could introduce
regressions.

VMMs may call KVM_SET_VCPU_EVENTS with zeroed events before vCPU/vGIC
setup is complete, where early init would fail or prematurely finalise
VM-wide state. Under pKVM, even injecting an SError before the first run
would prevent further configuration ioctls if we run first-run init early.
We also want to validate the input first so an error does not finalise
the VM.

Since non-NV event injection does not need loaded hardware state, I'd
prefer to keep the early init and load/put conditional on NV and a
pending exception.

What do you think of it?

___=A0
Best Regards,
Jia He (Justin)

