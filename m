Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=40.107.130.37
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796952387;
	b=P5/kRkP3Jg6tE/uxYWQVqFu3BS1C/j8aTce5Pl5z6sSviRZFw88ksNlERlP9ScMjeBAr
	 JUVGDy07Y2atw/laAB92OQQa9rP6PLCDe+m0xZptg72mplG5iY3cZYDYfTuj3o9A/B7fV
	 qPcU42p0ol7YTbzwxcIPD2WmfZdQ/JnY7taKe1i6F1Lb0AeUjT+0pjkbxmcCUbPrqxQ6u
	 jJWkQF7vVhqBzxSXeRGagVQDgsA+uqeWpX6dzP8GNoTCOpYTlHcZIqtC6aoFZY3gDWoOU
	 yq/Z9kRm9/ZOSRXguAyT6VOVdvG2mRUmCz+ooZlyRdrCFGqjwIsLpvztct2RfXeQqPg==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796952387;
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
	bh=zC8pFjoXtYxlofm6aSjQj1m0t8U9Vudi2MEWEH2lNpk=;
	b=AFuDe1rbVdK5YOUQuP8zE9gVQeXV/R5URIgvfo4mRwp1z5kP/S+MaxaPx/xbO8XEebIJ
	 UBigXzvB0xdkY+5S/7A0GJtnQBaRbzvf5ebNtq9hBN20IlAZ2x5uenrlWcsup9ej6kqvY
	 u+df1xcRG6x3Nj3cCEk020RokOhrqPeoDv67KOZbnJpErm8wOVvELNLBl3huDWFfUEoUo
	 VfsdEzG3K1noAcBqZXLrYK35ZKseDnrJIBFCuIn071FgxR8duvFUyLoDU+sLoyazlqBPe
	 ewX2HPAOLmQ+WG3h5Dg+WOOCv9B/aMlTTS992xxOht/Bm6IbqW0uLGAMqPV8PYu/z7Q==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b="JjY3/NPV";
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b="JjY3/NPV";
	arc=pass header.oldest-pass=2 smtp.remote-ip=40.107.130.37
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011037.outbound.protection.outlook.com [40.107.130.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9C0D606A31D
	for <kvmarm@lists.linux.dev>; Fri, 11 Dec 2026 01:26:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9C0D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=JjY3/NPV;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=JjY3/NPV
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=ieS8T9vnFDxvnJ81fw2O2DMOAPUMvFwC6g19giVu6nGu9g+1uqejIlywhUJUzHmOaI/dmJTturOrNJfpK+MsugIAd+oZLeGqYzMnIgldABDgZeluLqkIdFFYAKNZrBztmpuGGEivDVWXAoe9ukbwhufrCNO/yLOmZfyAEoqmnuzruHViWRQW6E+el3NcvpAm/l7OUVS+v8iu9XdNy2Z7UA0xmYZdGjmYrM/jKRD4uaAW3R3N3wCT+8j0uwiOAWoNelpqwmg6PkJkYW2HTnRaeCeGOTm8j2IB/hrl/jOqHwTIgwGQ+56oPVo30s6lVDdA5vrj7Wff2xOvehGg9fqvQg==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zC8pFjoXtYxlofm6aSjQj1m0t8U9Vudi2MEWEH2lNpk=;
 b=tIVcVJWL8t9DPm/2V48V/IM1SpCwMekihGvMZ/aM2b+N6Gta9BYSMyyqK9+SKe/9K2r3/ppfVINB1sa9Zw0qYH6S8wjHOzuuYLNURya5ran6kJSHn3q+OM6ulKTq7EjQIDV8nLya6dpYlR3DekLXQGMSPnIOCG8kgnAJKgeHubotOksZrmNv+puBLkCoebIGInUOkIrHnyBnXnKXFUEf1nv2kk0J+kbGF6DxnowKrgnmK5NDj/gssfsJ/nU6I5uNPxI44Xb7b5T9h7puWS/EJyJw9ljqqYcDAyTuobuJCvvqg/4FZAk4cd88MncrHSMVyVohLHdOCt1x1LP8lkFKkA==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=kernel.org smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zC8pFjoXtYxlofm6aSjQj1m0t8U9Vudi2MEWEH2lNpk=;
 b=JjY3/NPVt1h0KYkGKELsDmu/EkFg8R8y23IeUZJ8EtOYD+5oGEm2n9IyDBamPpZiIWvmjLIXPpZOJSfA1Gkr6QgrwNi/OorIyQnnAiajSSKcR5YwDeTT9lKVXGxr0B5Ic/iG45UTy7XC/7OAKCLvhhvv0Gds+4CgZWLZXyewTo4=
Received: from BE1P281CA0096.DEUP281.PROD.OUTLOOK.COM (2603:10a6:b10:79::8) by
 AS8PR08MB9504.eurprd08.prod.outlook.com (2603:10a6:20b:61c::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 01:26:18 +0000
Received: from CPH1EPF0000051D.eurprd04.prod.outlook.com
 (2603:10a6:b10:79:cafe::54) by BE1P281CA0096.outlook.office365.com
 (2603:10a6:b10:79::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.3 via Frontend Transport; Fri, 11
 Dec 2026 01:26:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 CPH1EPF0000051D.mail.protection.outlook.com (10.167.241.232) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 11 Dec 2026 01:26:18 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OCihmNk1TLUFYzjSbPxXl9j/kj4V4LsJ6gwRuP+2rb13Q8QfoRfrBpl78dHSXXZnESoIu8WxLmipsBhus8nHvFGqQMrgEPz0Fx/XuWu0tvzZrr3bgAUmoidz0egRcXKhORf8wJwO0y0qlK8OX8HiUHVh+Wv0j6GbEW4qxDzxS/UGYrOdBs5Ryy1kQ1tc0hDNRsIriWIcuxMWkXVy1bLzjkyXxlETb4TqZIBJNGjpJ8s+ojwuwch2iGiA78o6kZekDXMOjSzWaLexoF9R5I/W478h9h/1eI1tkSNtpU4x6D8UjDhAryFFfe4rOTMC1W3VIvmiiW0Simhm8RTwCfSCmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zC8pFjoXtYxlofm6aSjQj1m0t8U9Vudi2MEWEH2lNpk=;
 b=To4TyV/VD0J/96752auoxCa4BDsru44XN7d3yEcP5yD98wKI6WcJaHlhCppxJ5dNJo5jMM0EU5yPzrbmxljJbTPXUBzGY+DXTcjLu8bf7fBV194hfX3hMyRgx/qHzap0VSZC55gMiu1buP2fd7OjV5We3inB7JXEnVvWdlbmir4SOlj+kodrPh+gepsYVvyCxz0lrwoAOGt9/EY7aAsHykEH3WlWDBSpYud6rAoi2tfiXGgHT6XsuqG5Dfko9dauVrzXl8oCbni/3MVgvHHEqAJRqQfyKJ8mPNnzpZUBfMSNXS/MPBy5KorwMCfD6hieDKz4wjMfsoKm/kxWxB935g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zC8pFjoXtYxlofm6aSjQj1m0t8U9Vudi2MEWEH2lNpk=;
 b=JjY3/NPVt1h0KYkGKELsDmu/EkFg8R8y23IeUZJ8EtOYD+5oGEm2n9IyDBamPpZiIWvmjLIXPpZOJSfA1Gkr6QgrwNi/OorIyQnnAiajSSKcR5YwDeTT9lKVXGxr0B5Ic/iG45UTy7XC/7OAKCLvhhvv0Gds+4CgZWLZXyewTo4=
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com (2603:10a6:20b:605::22)
 by BR2PPFBC8E635A7.eurprd08.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 01:25:43 +0000
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155]) by AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155%6]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 01:25:43 +0000
From: Justin He <Justin.He@arm.com>
To: Marc Zyngier <maz@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>
CC: Oliver Upton <oupton@kernel.org>, nd <nd@arm.com>, Joey Gouly
	<Joey.Gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, Suzuki Poulose
	<Suzuki.Poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, Catalin Marinas
	<Catalin.Marinas@arm.com>, Will Deacon <will@kernel.org>, Mark Rutland
	<Mark.Rutland@arm.com>, Paolo Bonzini <pbonzini@redhat.com>, Sean
 Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>, Sascha
 Bischoff <Sascha.Bischoff@arm.com>, Lorenzo Stoakes <ljs@kernel.org>, Dan
 Carpenter <dan@pereq.eu>, Yao Yuan <yaoyuan@linux.alibaba.com>, Wei Lin Chang
	<WeiLin.Chang@arm.com>, "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "kvmarm@lists.linux.dev"
	<kvmarm@lists.linux.dev>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"linux-kselftest@vger.kernel.org" <linux-kselftest@vger.kernel.org>, Fuad
 Tabba <tabba@google.com>
Subject: RE: [PATCH v4 1/3] KVM: arm64: Initialise vCPU state before
 vcpu_load() in KVM_SET_VCPU_EVENTS
Thread-Topic: [PATCH v4 1/3] KVM: arm64: Initialise vCPU state before
 vcpu_load() in KVM_SET_VCPU_EVENTS
Thread-Index: AQHdhldb4xj4sfE8OEmhms/NjFbJTLdWOlYAgABJzACAAItmwA==
Date: Fri, 11 Dec 2026 01:25:43 +0000
Message-ID:
 <AS2PR08MB9786C9FFE067B048258704A7F7532@AS2PR08MB9786.eurprd08.prod.outlook.com>
References: <20261207142851.3709151-1-justin.he@arm.com>
	<20261207142851.3709151-2-justin.he@arm.com>
	<20261210123934.3405409-1-fuad.tabba@linux.dev>
 <86tskluky9.wl-maz@kernel.org>
In-Reply-To: <86tskluky9.wl-maz@kernel.org>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic:
	AS2PR08MB9786:EE_|BR2PPFBC8E635A7:EE_|CPH1EPF0000051D:EE_|AS8PR08MB9504:EE_
client-request-id: b1cbe587-8870-4be0-ad22-9c9c2a5fbbf8
request-id: f149f4f2-64f7-4a66-84a4-08df5725ac97
X-MS-Office365-Filtering-Correlation-Id: 04b81410-5078-4375-9bd7-08df5725c18e
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|376014|366016|1800799024|7416014|23010399003|18002099003|22082099003|6133799003|261026140227099003|261021121427099003|261022105027099003|261102123227099003|261022075727099003|261026121527099003|261028144727099003|56012099006|261102124527099003|10067099003|11063799006|261009223027099003|4143699003|38070700021;
X-Microsoft-Antispam-Message-Info-Original:
 JF5l33xah6KEnP/HLO2joqg/hRT9xs5xYzj8PmFfj+4BDhJhLQ95DUFGqyxgFy1Xxd1ccuq03z3bNBaHl3Adhp7fRHwORjnUyfEcQz09uj1Z+7By5ONyaZe323eVHdGI/Q2JoOvfQTb8pTaj+qvVHf1ZfSc5RSwUVj1hXSOnaZ/eqKC3wwfOQ5xnSwxL1JT5IsdmMYi8v9nnG3GYNhA0+HVIbk9VtWYHzm4Gbg+f8jCYGXSxSgMCEhGt0G176Lg8GzxZHAWtHfuk9z7O8G19YAq84SUcWOZ7gjF+uabJuG7RznsMrLb+B5JJqJdxj/g0j8nI+YA+rVpToLZBA2YP6fVwPtRUdYqLaQTny3qXh2sZOW1uqIqUxOZloiwde8QPwzZZi1oFE3/RcUGx5b8p4yFh3+CwqHKu0LZvEk5VBNpdroC07LRYvmgpuI93udn8+fqBKZZ8oDH212YGA530Enx889/+WuKW4oys8jff1FHWEQ0150p+eVbnYqRO4OZna1Hly+RXQCX3hqP1PB3wC4zG/l9gMSs/pXpPr/e8qNMwEXdgoQrWLrvYpxg7BEYlgG8XE0su011xPZlSfP+NArP5bpXKmJF/wXc/lkrhjL0uml5Xl9/t8Dgjx4dfojMtkuDkW9+vU4SBJZEtN8Gpvbfru9XvkQqPFHFJUyDNzTxoiX0L6c9wvnLLo7oojsqL5BZ1VFq+YLBsyY8k8rmp9S5EDTSz0UYpoEUZRXdHkfc=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(7416014)(23010399003)(18002099003)(22082099003)(6133799003)(261026140227099003)(261021121427099003)(261022105027099003)(261102123227099003)(261022075727099003)(261026121527099003)(261028144727099003)(56012099006)(261102124527099003)(10067099003)(11063799006)(261009223027099003)(4143699003)(38070700021);DIR:OUT;SFP:1101;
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
 ABegNncjcNq2DzOcBBBSUHd1aLO1vkpJRavaOjp8OO+vypaexemKJ29Dwjqdr4sn17BaLTtHMMeHh/jWO6dU3RdF6+ZfO0dRCRluBa5V2FKRog73UiDkoI/Nnxy3FF2GbMs42IrXvne+TQ+3Ok9JFKnNXNOXiqPSSAdfRE2QAfj2EO/M8+gA07ZoYt24Bmsrjg6m4RpJmgL54Pd75Sg0iYXnzoQJy+tqwTaB+V5R53UoWlr8Rzfn5z1y2uUROWYgAaPwQS5BpN+VruUB8WuW2aw4dSlY6gCpy1M35eXmoeVVgJm/8HQGTJ/EanA4DFqoTGKf+FgqDONubeENYU6lCQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BR2PPFBC8E635A7
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 CPH1EPF0000051D.eurprd04.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	f149f4f2-64f7-4a66-84a4-08df5725ac97
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|35042699022|23010399003|36860700016|376014|1800799024|14060799003|82310400026|261022105027099003|261026140227099003|10067099003|56012099006|261028144727099003|261102124527099003|261102123227099003|261009223027099003|261026121527099003|261021121427099003|261022075727099003|22082099003|18002099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	VhYQWc1SDpnuAgvV90A4B39rEX+yzLCOoSA79QWJwrWpNWOVVNeIDKsacRR1A3mUI3WMyqigF+TjU8iZ2Juiw8EkHMaQbnGjBPqgpYxqEo2Ge6h4Z3NDVncvHchAMRIDM5LkhX9zlzy6qimOzflZ4necLoVSgHd13hbqbb3Rde2pBgCAoHKN+NctfXLU8/fnJzvEg5/+xEcMYsGaPvNROGhTv194EWYTwD0lPeWphvjF5jTc5n/KP71JBWpkXfvYa/5obScVy4zs/LGvg9H7SOTSLyNEs86PpQPmS6oD7zoiccQeeBicEzF/H5V4dA9hZK3uM0mWfQr60Nyjb1mlRyNivTioDwCfvWHEQvXvLLnBWC2tsUpJGCBhaBO5QcqtlHu2vJAP0CKjGSGU2m3HCHp+v6hYkm3IEl6nEruWQpmd5G+mGMDpE0Y2CH/PHA3tjRWGg1CxJmzAj0xRyigQST4Xvw5x62Mvn6E4Fz0Byv4TGW49Aw54C5ZF6BteV6gKzL6x0m54+ATvVVqmWjXD7kTOMoKcItTzxaJ01+34ESaOUC1wygB0OX0+FSHo2SayTc4XhvWurD+qHL3b1tUh0hc7FhNtxFyELfMDPxjSKeB+5xBBcrHd6OpfXSFDuK0id7Zr7PrXq3x6jM/9b6Bv+NYH2QSgrk9joEsDhNXhBj90q+AyOR2PwGvKgaTTbMp3MqASEazdITzhu2H0FgRZ2w==
X-Forefront-Antispam-Report:
	CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(35042699022)(23010399003)(36860700016)(376014)(1800799024)(14060799003)(82310400026)(261022105027099003)(261026140227099003)(10067099003)(56012099006)(261028144727099003)(261102124527099003)(261102123227099003)(261009223027099003)(261026121527099003)(261021121427099003)(261022075727099003)(22082099003)(18002099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Y52OVIs40ByNUtB5T2S3VnLFzn45In3OKm6cbS9aKopXD1b7hglaJGJapSaSaQlkjlJmo2VG/JF/6L6nutNKx+nGePw1C2nac0rk6c5TXLgZIylGLJwIVCA9gNDJiPzRldqijY6bOZQ9aUTAVfOaYqpByIv37cgG1JTXBiKJpmaIAu6wzSA+P1iBLBtwQVe6IhaBWglK9hpgIyPubG0DLvfFIGlJO+hYEsQP4RB+LCSewxpvlXpHI51Oqj4D8cXn1jzG3IfzL8TOfwbibYKCKccptV4Q+rM7pFH7pLU9lhhdZZ/5gehyCA7dHSOuEXvhaqXq712ZUW+fdbj2GymLYK+pxso+x/7XHVUxs5ANSeF8qUFZq7K8dkfwht2PzWlPb8I1t39GLYcrBapqJXA6YO5gjsZZbKV6NFKPyX7t/7E+8WX2XapS7LUlLSGymZlG
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 01:26:18.1217
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 04b81410-5078-4375-9bd7-08df5725c18e
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CPH1EPF0000051D.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR08MB9504



> -----Original Message-----
[...]
> >  	if (!ext_dabt_pending && !serror_pending)
> >
>=20
> I'll massage this bit, and tone down the api.rst comment (it has way
> too much implementation specific stuff) as below.
>=20
> Thanks,
>=20
> 	M.
>=20
> diff --git a/Documentation/virt/kvm/api.rst b/Documentation/virt/kvm/api.=
rst
> index 7c8f32dabc7be..108e622446d1a 100644
> --- a/Documentation/virt/kvm/api.rst
> +++ b/Documentation/virt/kvm/api.rst
> @@ -1331,11 +1331,11 @@ See KVM_GET_VCPU_EVENTS for the data
> structure.
>  Calling this ioctl on a vCPU that hasn't been initialized will return
>  -ENOEXEC.
>=20
> -For a nested virtualisation (EL2) vCPU, injecting a pending exception
> -performs the one-time VM and vCPU initialisation normally done on the fi=
rst
> -KVM_RUN, so VM and vCPU configuration must be completed beforehand. It
> can
> -return the same errors as the first KVM_RUN, including marking the VM de=
ad
> -(-EIO on subsequent ioctls) if vGIC resource mapping fails.
> +Injecting an exception may require the VM and VCPU configuration to be
> +finalised, and therefore can fail if the configuration is incomplete.
> +This includes marking the VM as dead if the error is not recoverable.
> +It is therefore strongly advised to fully perform the VM init before
> +calling this ioctl.
>=20
>  4.33 KVM_GET_DEBUGREGS
>  ----------------------
> diff --git a/arch/arm64/kvm/guest.c b/arch/arm64/kvm/guest.c
> index 693e29b51bc14..dcdd07dd723cc 100644
> --- a/arch/arm64/kvm/guest.c
> +++ b/arch/arm64/kvm/guest.c
> @@ -790,7 +790,7 @@ int __kvm_arm_vcpu_set_events(struct kvm_vcpu
> *vcpu,
>  	bool has_esr =3D events->exception.serror_has_esr;
>  	bool ext_dabt_pending =3D events->exception.ext_dabt_pending;
>  	u64 esr =3D events->exception.serror_esr;
> -	bool need_load =3D vcpu_has_nv(vcpu);
> +	bool needs_load;
>  	int ret =3D 0;
>=20
>  	if (!ext_dabt_pending && !serror_pending)
> @@ -814,9 +814,12 @@ int __kvm_arm_vcpu_set_events(struct kvm_vcpu
> *vcpu,
>  	/*
>  	 * Nested exception injection switches between EL1 and EL2 contexts
>  	 * via kvm_arch_vcpu_{put,load}() and evaluates routing against the
> -	 * finalised sysreg masks.
> +	 * finalised sysreg masks. Similarly, a pending external abort must
> +	 * observe the vcpu state. In both cases, this requires early init
> +	 * of the vcpu if it has never run before.
>  	 */
> -	if (need_load) {
> +	needs_load =3D vcpu_has_nv(vcpu) || ext_dabt_pending;
> +	if (needs_load) {
>  		ret =3D kvm_vcpu_first_run_init(vcpu);
>  		if (ret)
>  			return ret;
> @@ -850,7 +853,7 @@ int __kvm_arm_vcpu_set_events(struct kvm_vcpu
> *vcpu,
>  	commit_pending_events(vcpu);
>=20
>  out:
> -	if (need_load)
> +	if (needs_load)
>  		vcpu_put(vcpu);
>=20
>  	return (ret < 0) ? ret : 0;
>=20
> --
> Without deviation from the norm, progress is not possible.

Thanks Marc, the changes look good to me.
The updated condition covers SEA injection for non-NV vCPUs as well, while =
the
documentation now describes the init requirements more generally.

___=A0
Best Regards,
Jia He (Justin)

