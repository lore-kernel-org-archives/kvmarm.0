Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.69.51
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796953037;
	b=tNMqkiQlNGfoAdEClMwMrkm/ZuEyJVLqTJBxJTniPVym/5hzOZNO7R16xswSvIOH78mo
	 Ad8pswQ8VNgl18X3ulDlObIVL0GNvTFuGVal0EDXebA3yJTWRZlZX0JF4ED66uE35SLQA
	 9XLWyGdFqEftEyxMUloSZWS8Q+GoIRuS/+iqgiM6XTk7Bgv+HkwnKqSjOf/tv6YVtU9fA
	 EUikzSyo6TMUfYBZiY5ZaXKp+Z8KOuP6Vxa2LreCllmjbQUeYV0sOaCqJRWaHh/wPCkji
	 RTQsoRsi8a6ZXRbWEFs9DFRt49nHKo7ZXSDxUCeoavgUS4l9ji5AmGcm+q5sqtZNAog==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953037;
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
	bh=8dN4ck66Mb6nzwv5WkdjyUhbqd2N7pxzUxHSqVM0i6I=;
	b=am43JvvKkdVgLCZy0EBUCaZciOrDqkKtlJdFQz0o6OeNL+8ZMzajJkiX9ydy3rrkd79+
	 gzKh110RIflwSVCxgBBEDUKbB9djcLIt7Lb1ulCGlPq6L7IKtmpvURkfuJDFybbL/n6Jh
	 uLWc9QUTd+GAZhtL7ax5a2tDXc+UKoR/5bu5iXOOAhoW5AFx9js+sHG/9WzcW5WNTd5np
	 XIGxXV+hG6tXBQxsjy2Vd+Vbg7WjJU7el6APk0PMExIQKRh5DBBQsay/2aFl21pL2ZSsv
	 A9LIYVitueGqQtmz6Rbh1tktqj8+UQDNYq0hJJ0ll8tcyYfwWqzV/c5fesGQgMvJ08g==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=DXWWpE60;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=DXWWpE60;
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.69.51
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010051.outbound.protection.outlook.com [52.101.69.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1043B606A31A
	for <kvmarm@lists.linux.dev>; Fri, 11 Dec 2026 01:37:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1043B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=DXWWpE60;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=DXWWpE60
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=r65MDUn9lFk66q2vEs4mYwj3IXY97IX/xPrFRt/eGArkVEFQKMXzwtGKnlQxN5Zzw8UrBp9hUnaBIW2KI4tCNKMPVa1pjTgkdlN5TWDtPYUtMGmNjVr2rYamqY676Eo+fBBoX5xH+vQtoXMduXBqK4v8Ds4Z64HM8MDjIzjeRaI3iG5L5btJ4vPhb2Q9tWQlHc7TMV2GCZWfa0HFAZCRH2MRoktLga8BpuPjSrKqJIT6P7FvwJUY2JZBp1/0JhJqvfsyu47jX7pZGhoIp8T74OOae7ivz3z5QCexVaPezqpUpxxTe1V1i71a3BFg2QpXG54+8KpJARZX4G0JQI68Yg==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8dN4ck66Mb6nzwv5WkdjyUhbqd2N7pxzUxHSqVM0i6I=;
 b=dm1Il2bG2oBOtOtRQqGHMc2c7aBaN7qzrpa5S+Oli+migQHZ2chkiA+VZzsb0zmSlwG9YVxJhoG3Mtgzx0tRusGmxYQvnGmQ6sAbbIcInLHcupFEsFR5OlmSro9eOlpO7AjP6ZOh1CgU6UExVZ2mJ7a4ZZBJG+OsPkwIIh3usUIkf0fC/hatINtz5biXRCZiAZdnf1j0Ua23Yo6H8rcr0o22zodRYieYDUX0lSo//mdw/KNNaWnsVy8pABJh81aaSoPce/bFtQyZ++JRtbhJQLhgCMmaZxTQmUti2nBCmlsClmuCiglHrF9iMbVxzcJWhGUv9IrMbQ8gVheg8Dhyhg==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=kernel.org smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8dN4ck66Mb6nzwv5WkdjyUhbqd2N7pxzUxHSqVM0i6I=;
 b=DXWWpE60Jobrg0N2AjCGrR8AZghiWSUvm4Oudoj8FST8F1M/bBEAN/yJYdm4x23K3YpK1wgZiVaJFSk6ABGD94AVa/veja9LovkFYjSrFBD6MOBHkdjPj/XRIeNIJ+oovfxCJxOwK0LmhuiMyC69tl/PoK12dB2oyfHk5Z+Xys0=
Received: from VIYP296CA0012.AUTP296.PROD.OUTLOOK.COM (2603:10a6:800:29d::13)
 by DU0PR08MB9252.eurprd08.prod.outlook.com (2603:10a6:10:41b::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 01:37:06 +0000
Received: from ZR1PEPF0000E6BA.eurprd07.prod.outlook.com
 (2603:10a6:800:29d:cafe::af) by VIYP296CA0012.outlook.office365.com
 (2603:10a6:800:29d::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 11 Dec 2026 01:37:05 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 ZR1PEPF0000E6BA.mail.protection.outlook.com (10.167.241.73) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 11 Dec 2026 01:37:05 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=V38Qbcaj6hvbGZ0g5I6f6jyV+cjNBPQbHhk4FdyZLmAi0GNB2L/lTE1ZyKWis+e+31TevO/L46gH4CjVA6kHi39GMxQnq4Ci8DLYqm2gttgMQu+ng0hcEJvDjIQK2HOqvlECS3XGlQwRxONGNi5si7V83e8OUeiA53TlTacpenF66qqr8bKS87ZRyiBZ2uSh0kbqbVOC8bdE0S7zbew62p5Iwi9iLsDvWJCPq3QbmZQBf+WaCv1YIjfQ+NMkbmZy4ZUFsjdPfGeOiH1k++9dIwh+uxJKgIGQXz8yHgr6Uf/3WS6ce2g4+Nnnb4CN+I/ecCKlubMwWkHl4NTSBG3Qlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8dN4ck66Mb6nzwv5WkdjyUhbqd2N7pxzUxHSqVM0i6I=;
 b=CVl1J4pT9JBIOpkTxJop18Ml9OcFkuCw5Qw1A/QWK0/8UTKosRrFznChoZZc88aAp+8Z7F7IW/5mz1L1uQjhBIujeOZP8y0zG0PpQ8uF2ZbkHKAvSZYsG4lx2J8I3jTM+B8XsZRCJwWYGTjKU+R6Nv7kMT08/mF4KRPd708agK7Y2xot1suBpGM6qb1YbaOqo9Sm8svRKcD5TbuvwnTsvOkAzAZRJAmOjim94Zl1pxPWXrcPFgweGZcEu4uVcL8yXApoDhpLfsURAOo1V9Rel069WGButK8DAKZKvYl0Iem4+ITjmSA0ry6oMqkpLY/L5HkmuiVLS0e9VGluJp2Duw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8dN4ck66Mb6nzwv5WkdjyUhbqd2N7pxzUxHSqVM0i6I=;
 b=DXWWpE60Jobrg0N2AjCGrR8AZghiWSUvm4Oudoj8FST8F1M/bBEAN/yJYdm4x23K3YpK1wgZiVaJFSk6ABGD94AVa/veja9LovkFYjSrFBD6MOBHkdjPj/XRIeNIJ+oovfxCJxOwK0LmhuiMyC69tl/PoK12dB2oyfHk5Z+Xys0=
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com (2603:10a6:20b:605::22)
 by PA6PR08MB10695.eurprd08.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 01:36:31 +0000
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155]) by AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155%6]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 01:36:30 +0000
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
	"linux-kselftest@vger.kernel.org" <linux-kselftest@vger.kernel.org>
Subject: RE: [PATCH v4 2/3] KVM: arm64: Initialise vCPU state before
 KVM_PRE_FAULT_MEMORY
Thread-Topic: [PATCH v4 2/3] KVM: arm64: Initialise vCPU state before
 KVM_PRE_FAULT_MEMORY
Thread-Index: AQHdhlddTPM9DYcYPEm74QY59e/GCbdWPpGAgABJowCAAIm2cA==
Date: Fri, 11 Dec 2026 01:36:30 +0000
Message-ID:
 <AS2PR08MB978633A6ED3D3D04141E835EF7532@AS2PR08MB9786.eurprd08.prod.outlook.com>
References: <20261207142851.3709151-1-justin.he@arm.com>
	<20261207142851.3709151-3-justin.he@arm.com>
	<CA+EHjTwpve8Akoz_r-5w+pVxQaH4hd0x9HQMqT0eyHY_FT94VA@mail.gmail.com>
 <86se05uk9z.wl-maz@kernel.org>
In-Reply-To: <86se05uk9z.wl-maz@kernel.org>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic:
	AS2PR08MB9786:EE_|PA6PR08MB10695:EE_|ZR1PEPF0000E6BA:EE_|DU0PR08MB9252:EE_
client-request-id: 0c2ce6e9-ea5b-419c-96db-73454907c09b
request-id: e32d4166-ac7b-4135-b2bb-08df57272ebd
X-MS-Office365-Filtering-Correlation-Id: 00fc76ab-285d-4af6-a15a-08df5727437c
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|22082099003|18002099003|38070700021|261022105027099003|261021121427099003|261026140227099003|261026121527099003|261102123227099003|261028144727099003|10067099003|261009223027099003|5023799004|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info-Original:
 3y3EQn8Y0op5nPb134wt7gBuJnewU4/IrQvslxqyfJ8jRAypKqez5OHC9WiKSA/ZzeaKDk083nkyGLsXQ+r9kiiaf1vh9B1QKfGqqPZSVWGWyAaM6pBwoGA/iF1PXbGwkvt7vf6SMlveYR+cDR7PaHsFF+J5v/Q21oPUSTA1CZe4CEWP3J9+XfBH+BUCgSu3rJ9xi96Y1M058RSwgXbYU3tPZ+Wotd4NTDTY3I13XHkKy6s904W8934c1fLkZt5hAVzhZUdsgzl1GJHTIdXp15zEnA4MFjIuf/hCCtdPNHqYVnYYzqIiW5VX/YzFk6+RATtdqWZcDXKTwc84N19I0fJx0K6N5z5g5DSA9fd+LdPdl+FHBJmstdk9ad2PAYncdAnSMEA1eOOqfxA52mfBatTwdC+afhDGFMVuoiU/qWweGb6Aeb145PmKwKWW1lLxDshw1Z7AD/2VhCE2s4C55t1LUbgJ5FUk6VmIlDlTGgGaw5cRZjSqpCCZ1nr3UREZAUIACAH8s9DjpfRkb8mwkTR49d4OEArm/F2nilzvnde1PDWIX/0aBU6QxhT88w7+ESGYh7z9dNwUFpfW5lBMMzXeqg0pJ0yY5w1OEExLYyAq/CTBnb6ZS8dP5RGV2p29SZEfpymUuMEtuP+3QnreAz6K1rPHJhtdYtaeScbqVUQQPAs/BplS7cokBpL0Pl54os3N4TyuYHwlAqiYse5V/56o23XpNpONRmaW5bEgyLQ=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(22082099003)(18002099003)(38070700021)(261022105027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261102123227099003)(261028144727099003)(10067099003)(261009223027099003)(5023799004)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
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
 KJdLFV0cucnGrZfFraNnozV1KFCaygEy5fdx5AqiGiSRtFNOoMGEKj5XjlV/FpJhRAzFbL/w8bGPxOTShOEho4RXJNNA0Pg2BR8XIuJDXTk/FAW8ZMH9Ckf80Gsy1MUIrnbv7gMYnP4e+UPuXL7nHm2Bg/3J15bVimIMsAEw9pUXaFbXQzfKkmj761gqxJU+n8FxpoOY+wa4vL4yXoOJS6GRL2D4Znok88EZtWMvN1RpkFoei4hvJnfr/T5NnERPxWa+NBM4u7PKbN2wH50pOqKVVSvP6Y41J6Rok6RwsdpjEn0CVbcMsoOO2zLv7rdigkl4k/1ZjbaZ8WGcqHqcEA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA6PR08MB10695
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 ZR1PEPF0000E6BA.eurprd07.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	e32d4166-ac7b-4135-b2bb-08df57272ebd
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|14060799003|36860700016|23010399003|7416014|1800799024|376014|35042699022|5023799004|56012099006|11063799006|4143699003|22082099003|18002099003|10067099003|261026121527099003|261028144727099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	1dP21LeIXETlszBKmuIzEAzqbEYLaqPLEEOfRijbkdCWTFsn8k86qz3uc/vCMIC2nLtjtKEJMC5XoTT06LXcgdadZolxksuWY5MrM7tTqOiQ1cJe7ymrQJdLkJGTJHUylt9fLQW5uK8d1S8i8mnf+kJ7Emc7BqyvQd1AWqTNsybZWhV5sbGRyD1J6cyUWSKTpVds/S7ZLMx10qemdZSIFFGBsrpPhRiAQ0JHcuRZ07Q9ocvFJjwKiC/bTwOjYSnKNd1jljU7lN612s9ZjDK4dujesaI8UD0vc7CjGDgAQnlWeHL4WbFVuxkOgSu0WNkDR9oeg4gCb0J7PVrNBkq6OqRhWtvIJRIgJnjMGs++bw+oN1q+BVIyOhOqcR0BRRpUGLfFsrj0IAdGuSYydsCw8v08wziYRlvHfwwj3fM0ZgM1AMJLnbhXPwjLIobmv/Pb9tVhtupbW84HE0Ic7lPyb4QCTWuiqHsWhjbrisjzWyQq/PVR0M5G4445tdeFG0W9ohg6/FmwerRUkz5o/rKiEnXZkfEvmQSVlt7z3S+k3U9q0iVyka0abKzihSdh91REfPuJVhYD+r7W1fvu3jqXQdNXrG57OudAXkwiFc1mCRbB/xZRzQtiuAidIBdz1ey2bEpKI71araF06z20v3kpPA3H4XJnDse4nFyaT5eDS+i1BCe5dhAw3ABJNpOpam8Z2STYZTJQerfxgTmrJ3ertw==
X-Forefront-Antispam-Report:
	CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(14060799003)(36860700016)(23010399003)(7416014)(1800799024)(376014)(35042699022)(5023799004)(56012099006)(11063799006)(4143699003)(22082099003)(18002099003)(10067099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	RFyNMIP1+6f+J5AZANYBrOaGN1zTlaltkidl4AbKs6lmFqZXHWry6WQb23rbxOqXov1UxDMSY41shWLesyrIXE/8w8mOPFZ2jEeHZULQpZElsi6Lly4JRhC6UoQdbw56XXvWYRdrSdwniowGTGc6Z+42gT/Jrq5nT4s9yg7w5Ie/7lTZbRwjafzLUWIilDaZPrRlli/LdGyLuF2K03y3zHWPeF9CZm7Q7mte3hWNZ0hT6iNo+KAtQAOfbIZbC45X2aFHoC9yeYA4Si8ucubekuD3jTT5jVDR3lTomwUuyz+D/6jPJpwzDuxSy7ic1ScBX8r7Xm1MWfd+T0h5CyQLK9ylNAEJrhB96xHmYL8j4Ao2I9red7EyHas1DtLP2bMx7qV8CCN27yI7UICvAf37dmtvfABMDuGn9wXqKF8am94ILaBAfi2Gs5UDXCA2VmJ5
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 01:37:05.5945
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 00fc76ab-285d-4af6-a15a-08df5727437c
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource:
	ZR1PEPF0000E6BA.eurprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR08MB9252



> -----Original Message-----
[...]
> > Could you reword the last sentence? What keeps an immediate -EINTR from
> > finalising the VM is the signal_pending() check being ahead of the init=
,
> > not the order of the two checks. IMO not worth a respin just for this,
> > but please fix if you do.
>=20
> Most of that commit message is pointless (and probably AI generated).
> The enumeration of all the things that can go wrong means nothing to
> the reader, and it is enough to say that this ends up access state
> that is not yet initialised:
>=20
>     KVM_PRE_FAULT_MEMORY can call vcpu_load() before the first KVM_RUN,
> while
>     KVM only initialises most of the state on the first KVM_RUN.
>=20
>     Call kvm_vcpu_first_run_init() from kvm_arch_pre_fault_allowed() befo=
re
>     vcpu_load(), matching KVM_RUN's init-before-load order, and check for
>     pending signals so that the init is not performed in that case.
>=20

Thanks Marc, your changes to patch 1 and the shorter commit message for
patch 2 both look good to me. Please feel free to apply them as-is (and
let me know if you'd rather I send a v5).

And yes, I used an AI assistant to help refine the patches and commit
messages. Please let me know if any disclosure tags are needed. Otherwise,
I'll follow the current community guidance.

___=A0
Best Regards,
Jia He (Justin)



