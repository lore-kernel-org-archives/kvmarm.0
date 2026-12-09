Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796803193;
	b=Jn6p4JMojAL4B25eCvyxWFcbZn8fErF5rF4m3e0t0Oqzu8FM1RUm9uX1yaKLvmXORMti
	 Dn6YAIz4XXdrzH3Q2ZY7zYN7fSPP9nVma+92gmKy48BbaJsDCdgwr1x7SS71Gz0ZyFWsP
	 DGJaCboJee0FVGySlZFefNK65J4snw+y1ytictSgmKZbyOQAcCIBWrDxB0DiLXTOmWVIM
	 Fz3m+j2MSf5rHRJx4klAEuRq4dSOanHJVlNzCPsBmvE0xIcsEUvZrwgqn9LC3diZK2c4Z
	 JdEStv1Qiv09k5ldmeq4YBBaBOmEZ9jqJiNGN2A0fX8a2COFI1Sm3mUWs5y/d81HQWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803193;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Deferred-Delivery:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=L6DaGMFO+D4HFUYKItD9GH6oabvAOYmSOlXNY0mwRmk=;
	b=RGRYp2FZcBAcGK19JVi60+btAYbrEJRsaZOXqCkSXM2wgGbY7G9RGGwT2JWl5uQlCmLb
	 H4/IAWSOiW/QfxXLXkkFaUC+4eu73Yx2Vx1nkXTZT732ovUvt2dCvx9nwBjhfxymGM7eW
	 Jmd/WnPF6lPOt/QbbcnYiWtPFhl/F0yLSAyUaBX/MLJLYz/y0ygBnzrsmR79ZHo5ESwm5
	 vtsIYD4MTj7e2jz2LOfPPte6yJuFLBZcmqRwqta3MaKKayiKxExMiDeQHMMY0tjQFGwGt
	 srVMFGJIvqxjaKWBFqihNd0Hvn3dWdPtY2Kdyq8aR/ozKNkmkwWzuPdpIyfYI7OLFMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fujitsu.com;
	spf=pass smtp.mailfrom=fujitsu.com;
	dkim=pass header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=selector1 header.b=jRd4SFTr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.10
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010010.outbound.protection.outlook.com [52.101.228.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7DFA606A32F
	for <kvmarm@lists.linux.dev>; Wed,  9 Dec 2026 07:59:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7DFA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=selector1 header.b=jRd4SFTr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=D6gfa+eEQXcL2WTX/i14glrR6B6O3UE8nrvEcwokaQXEMDx/D27OycQ/FQJQ0jWDaCA67B/VrWOgENJo4lErckZFlETtOAl17NDNOhwGkIcZ+/URmCDZHf/MLISFXk5Jfrh837xlIz8qFsFLOKZA9s0cDBU5a/pBRZ4xVPXOTg0f3QaxpVMtNbGhB/EPNXu8CRpue2IekLOL0MrMLI1UYQnzjSXUQkFqzn/Xxw/bIBs+jcIvS5E+HbzV0K654eglCWhU400MdDZ8+xj1H9AZMNCiT7i6bqg+n5kPHPj/X7JdBFBuXSjXI8xn20XxEDuOw3FiL41nsAZ8iK2pPhLBXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=L6DaGMFO+D4HFUYKItD9GH6oabvAOYmSOlXNY0mwRmk=;
 b=rUPtqnWs/kgKFgV5XRn5afVxbIxoID52fDdeHp/3TTDwhD+azO2NBUCF6v9+Lf8Wnnul39d4IDB2iDW67o62k4YqDepf3bT+x8ynFwSkxuPvWhtVIaXxdNdED5MwXc0goh3DJkkpaX2MFvGEK7Akq4WCZ4VMKu4z8DlRuAX2y6XYt9BBAtGAfXGcDvCCuWVV64ncFfxsrvIZGcyuTjcNbPIi3kdjqOHX/gI4yQKLwsIrtjDhviw3x18cnlqryEP5pF0ix43xl5QnhXMxLAJjyRPOUvhxcKEvy+qF60hzDL34Pt6Js0MJ61P8Y3Ma0kgSZFb1UM/JPTPmozMGe4ntmQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=fujitsu.com; dmarc=pass action=none header.from=fujitsu.com;
 dkim=pass header.d=fujitsu.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fujitsu.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=L6DaGMFO+D4HFUYKItD9GH6oabvAOYmSOlXNY0mwRmk=;
 b=jRd4SFTrqJSvHj0bCgiYQr7/L2EsmR//Vu1YIv3torlHqUl4sCp26Hv5Ih50dvH0kSY4nrB109GMDvoapqT1DYAL9/YHFl+OUnYMVhTjE2xR1T6AeW54jHViR8XV0iRK1GiDxOwL/VnSl8pLBRRpECWqyHIWTlawJjIbKxYOTFR/kU+3fTWoABRfRzHVk7latAfJCdSFpysQClwnP22PazTdGv46sBjnyv8UoAj9kJWcjonWlzz41y2D/2Rrf7la+C69cAnFyT63vrc+HMnvjDiw86n+92LYNfWV70AJdGuv9XWhzmJAxvbLljWDjjDgfwYLEJFFIE4y2HxbVCOHzQ==
Received: from TYKPR01MB884413.jpnprd01.prod.outlook.com
 (2603:1096:405:3f5::24) by OSZPR01MB6766.jpnprd01.prod.outlook.com
 (2603:1096:604:131::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 07:59:49 +0000
Received: from TYKPR01MB884413.jpnprd01.prod.outlook.com
 ([fe80::c712:1f24:a770:a4c5]) by TYKPR01MB884413.jpnprd01.prod.outlook.com
 ([fe80::c712:1f24:a770:a4c5%4]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 07:59:49 +0000
From: "Tomohiro Misono (Fujitsu)" <misono.tomohiro@fujitsu.com>
To: "Tomohiro Misono (Fujitsu)" <misono.tomohiro@fujitsu.com>, 'Catalin
 Marinas' <catalin.marinas@arm.com>, 'Will Deacon' <will@kernel.org>, 'Mark
 Rutland' <mark.rutland@arm.com>, 'Jonathan Corbet' <corbet@lwn.net>, 'Shuah
 Khan' <skhan@linuxfoundation.org>, 'Randy Dunlap' <rdunlap@infradead.org>,
	'Marc Zyngier' <maz@kernel.org>, 'Thomas Gleixner' <tglx@kernel.org>, 'Radu
 Rendec' <radu@rendec.net>, 'Oliver Upton' <oupton@kernel.org>, 'Fuad Tabba'
	<fuad.tabba@linux.dev>, 'Joey Gouly' <joey.gouly@arm.com>, 'Steffen Eiden'
	<seiden@linux.ibm.com>, 'Suzuki K Poulose' <suzuki.poulose@arm.com>, 'Zenghui
 Yu' <yuzenghui@huawei.com>, 'Vladimir Murzin' <vladimir.murzin@arm.com>
CC: "Kohei Enju (Fujitsu)" <enju.kohei@fujitsu.com>,
	"'linux-arm-kernel@lists.infradead.org'"
	<linux-arm-kernel@lists.infradead.org>, "'linux-kernel@vger.kernel.org'"
	<linux-kernel@vger.kernel.org>, "'linux-doc@vger.kernel.org'"
	<linux-doc@vger.kernel.org>, "'linux-perf-users@vger.kernel.org'"
	<linux-perf-users@vger.kernel.org>, "'kvmarm@lists.linux.dev'"
	<kvmarm@lists.linux.dev>
Subject: RE: [PATCH v4 0/5] arm64: Add workarounds for FUJITSU-MONAKA CPU
Thread-Topic: [PATCH v4 0/5] arm64: Add workarounds for FUJITSU-MONAKA CPU
Thread-Index: AQHdfjFbCFJs9cvwX02e108TwGE8VLdUZvXQ
Date: Wed, 9 Dec 2026 07:59:45 +0000
Deferred-Delivery: Wed, 9 Dec 2026 07:59:01 +0000
Message-ID:
 <TYKPR01MB884413B8A0ED661A06F529B190E5552@TYKPR01MB884413.jpnprd01.prod.outlook.com>
References: <20261127-monaka-fix-for-upstream-v4-0-3395c415bbe4@fujitsu.com>
In-Reply-To: <20261127-monaka-fix-for-upstream-v4-0-3395c415bbe4@fujitsu.com>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 =?utf-8?B?TVNJUF9MYWJlbF8xZTkyZWY3My0wYWQxLTQwYzUtYWQ1NS00NmRlMzM5Njgw?=
 =?utf-8?B?MmZfQWN0aW9uSWQ9NjBhMjYyODgtYjBjMS00NmEwLTk0MjYtMmQzZTIxZmM0?=
 =?utf-8?B?OTU4O01TSVBfTGFiZWxfMWU5MmVmNzMtMGFkMS00MGM1LWFkNTUtNDZkZTMz?=
 =?utf-8?B?OTY4MDJmX0NvbnRlbnRCaXRzPTA7TVNJUF9MYWJlbF8xZTkyZWY3My0wYWQx?=
 =?utf-8?B?LTQwYzUtYWQ1NS00NmRlMzM5NjgwMmZfRW5hYmxlZD10cnVlO01TSVBfTGFi?=
 =?utf-8?B?ZWxfMWU5MmVmNzMtMGFkMS00MGM1LWFkNTUtNDZkZTMzOTY4MDJmX01ldGhv?=
 =?utf-8?B?ZD1Qcml2aWxlZ2VkO01TSVBfTGFiZWxfMWU5MmVmNzMtMGFkMS00MGM1LWFk?=
 =?utf-8?B?NTUtNDZkZTMzOTY4MDJmX05hbWU9RlVKSVRTVS1QVUJMSUPigIs7TVNJUF9M?=
 =?utf-8?B?YWJlbF8xZTkyZWY3My0wYWQxLTQwYzUtYWQ1NS00NmRlMzM5NjgwMmZfU2V0?=
 =?utf-8?B?RGF0ZT0yMDI2LTEyLTA5VDA3OjQ5OjIwWjtNU0lQX0xhYmVsXzFlOTJlZjcz?=
 =?utf-8?B?LTBhZDEtNDBjNS1hZDU1LTQ2ZGUzMzk2ODAyZl9TaXRlSWQ9YTE5ZjEyMWQt?=
 =?utf-8?B?ODFlMS00ODU4LWE5ZDgtNzM2ZTI2N2ZkNGM3O01TSVBfTGFiZWxfMWU5MmVm?=
 =?utf-8?B?NzMtMGFkMS00MGM1LWFkNTUtNDZkZTMzOTY4MDJmX1RhZz0xMCwgMCwgMSwg?=
 =?utf-8?Q?1;?=
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=fujitsu.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYKPR01MB884413:EE_|OSZPR01MB6766:EE_
x-ms-office365-filtering-correlation-id: 12a18a8b-c22e-48c0-67b9-08df55ca65ec
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|376014|921020|38070700021|10067099003|261021123027099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|261028144727099003|261026140227099003|261026121527099003|18002099003|22082099003|56012099006|11063799006|6133799003|1580799027;
x-microsoft-antispam-message-info:
 WwszNW0Xyu5p5udAygktoia9COWrqlM1LwiQ+cpiykjY3OvA5u2k5DUJsjGN2tBDrhwhYblGkyYO/MNGYlQhBlO8UHzY8CR9uO1i8w+RsJt21Gbl98XCjvgW7KQtShAPzhgb8DBNDmYNl3VOi0KdqaBknNkQtx+KjUv2qGqq87ICmksLvt5e4e/HpLDuzYek3BaS884f6X47mnlSWZgtEPno1BVPM+8PgXGy2YbG1NiMeuimpIyEPww+TBUVlX8eW8DU2uhou9pH8q0w3iqKUMvxlJ8R98IcaH14AltbOAlBua/S+qBR0ZP2zkpofZf/LAGFKm3sYn4plJG0vpN87KNxOU2iZDz4WTLKSURhyWok40jTVBr0IHW3R+fkLwU3nuNgk9RUevKbnpMVOp6nlTjdrAm9Iz3Eoun4B2058uEcXc00AHplbnxpYzbEwalK+at4MNvCZPvHvwRMwB1xfFoIF1kVEYyNX+YjyBJM+NwLQjC6jwSmbV+//gWB57KQ2wdQcwG9na9bsKRGn1wD12QnTacgOeytthO9FYR5/41m74iEeBGnnPNCa/OGKW6EGYUg1cv/ujGls0BiDX5FTgBtnre+0YipXNGOO3yAIjJvB/D8UJPG/YqYpDAooJ+2n2e1yamOkPLhtL2B+wELsgXGZIZoZ5KqYi+5H2YBZgvHaz0YPZ4YjSoKDKAMHfszwJsjxVqgjxsp/wyVsf35HQ==
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYKPR01MB884413.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(921020)(38070700021)(10067099003)(261021123027099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261028144727099003)(261026140227099003)(261026121527099003)(18002099003)(22082099003)(56012099006)(11063799006)(6133799003)(1580799027);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?VEttTWljVGtDc3c2RGR1SG5NR1V3ZTFHeFJ6RkVuUTkwOWRQaTFubEF1SEFt?=
 =?utf-8?B?QkVMVDc4a3U3d3FSR3hXNXg4T1VtU2c0dTM2b0tUTmN4em8wbGVBamtlclFH?=
 =?utf-8?B?Q3ZGMGRJTTdJOUZDNzNEM3hIVWRqd084N0dtZ1p6WmlSVmlzTCt1cm51cTZo?=
 =?utf-8?B?dTF3dzdoQWIxL2NVc3p5VjZPMmRFMDFoREprSVQ1aElDL09MdkRJNkVnUXdI?=
 =?utf-8?B?bDBtSHp5djFVRkJ0U3lkMkRzRWNwSDJVQW5YS0t6RmdWbzQrOEJIYjR4RFdQ?=
 =?utf-8?B?U1gwY2hTYmN5Qi80aFhkLzg1ZzEzREY5U1g2R3JubWdER1BNRVZqckhBeGVC?=
 =?utf-8?B?ZG53azU3WHNKeWVxL015bkFGdC90RUpzTHBkVy93TSt4ZkhNd2dKWTBsYlQ3?=
 =?utf-8?B?aHlaWldLR0M1eFM2NzhzZnhjS1RQUk4wUE5KekRXbFlTajh4eE1sWUIxdktv?=
 =?utf-8?B?SHE2UkRvM093Y0pWQ2lBRFVYMU9CUTh3M054NWdERW54NkMzMFVvandyL05C?=
 =?utf-8?B?djd6TkxIdzVyUnJnRENFQ3BOV3VMQlJpZHZLS2hNT3o0eTc1OW8yRHJ1TE14?=
 =?utf-8?B?Z2psTit3eGpzaDNEUUdpUzV5K3BGc2pmUUoyUmE1S1BZWGxFV05sV0tlTTJ3?=
 =?utf-8?B?K0tDeXZtbGJEVXZURUdWTi9KR3RxSlcySGVXaUwzWFRVbUlvWHlycDByQ1Fq?=
 =?utf-8?B?SHcvaHlPRWpYNlNWeGVBTVJwOW8rekxSRWtKc2NLSkZNVWo4T0d4OGtZYm80?=
 =?utf-8?B?RGpxZ2o5VzNDeUdCcjhFNmR3S2lFVTBVMTVQZ29PZGgySkljbGwxRW9vU1Y4?=
 =?utf-8?B?U3grWGdFbFgvM2JDeTFmRzN6WHFhNTQrMjByelBrNVhuODFNY3R4UW50ZWNL?=
 =?utf-8?B?ZFRTWCtHOVEvcGZycnlQcVlkc2RndVBIQVRxUkZzeUtEcmYrNWkxVEVXN3RC?=
 =?utf-8?B?SVRHeWYyb29SRWladXNJOHBiaHgyQ2h5bXNTOEJscWZPT3NsT1FOMWd3a21X?=
 =?utf-8?B?Y0wvdVZXT2Y1UC9oMlpTQlFMNHEwVFBvMENQK09YVHQ5ZkhUZHNpUGFpLzEz?=
 =?utf-8?B?Q3MxaE5XSEVjbzBmMWdjbFY3QlFXbldlUHVXV2ovdW1Bd25WdmlQMzJ1Qm84?=
 =?utf-8?B?UEgzaFh0NENSVWhUZWVEZVJaNndKMy9xcDNsNnQvNmRvdnprVUlWek9vQVBS?=
 =?utf-8?B?UjJVOEtiNU9aTXUxcW9sSjlZUnl1RGJLcVNVbncydmc1KzBhYStNQ2tRM0wz?=
 =?utf-8?B?QlozS1VMMW5WNktOMlJLUmk0TEZRR3JCZFdrbWF0ZXNHVHZEdll5a0pFdlds?=
 =?utf-8?B?KzZaWGU0Q2d5cWt4bFhJbk9GS2g4eFFIU1F2WW1LcGRVUWp1NWozNGpRSUFV?=
 =?utf-8?B?NlZlYm12dCtEMjY4cnF4WEF6Vk02S3ZTQ28rdWlRNFUvVnlQQWFiZDcvenZG?=
 =?utf-8?B?cFQrTEErV2FxY1NJaGN4UUNLZnI5b1ljQ3FWZEdqVmwwWHN0WS9Ld2tMUmlo?=
 =?utf-8?B?cXRTQTMwQVRBV0lkS1FZWnZhQkhnU2U2VnJwemwxS0JsMXZaZ3ArWERJdFFu?=
 =?utf-8?B?b3RGK2N6YWFWWmYwUnhScENWM0VjNFRWY1ZMS2NENnFYZElST2N4Q3c4Z2Ur?=
 =?utf-8?B?akYzNGViZklGWnJDdFh0c0hKekJxZW96NzdzeHBDc3JqVnAwanNSTm1ZWEpQ?=
 =?utf-8?B?ZDdNMUM1NG9rS25yM0t0VkhYMzlFUmE5aFpGWmtNRGRYZlltMXVDK1lPaHIz?=
 =?utf-8?B?V2ltcUFNTUZhUGFyYVlZcGszQm9zeVU2V0Z5SXd0NXhYVXJyU1F2eE1DYWJE?=
 =?utf-8?B?aWtqNUNVUDhMOVpianNPc2kwTm1WYjVqalMwR1d3cUJKQmRvYkZDZ0Qyazdt?=
 =?utf-8?B?eGUwTUVtblYrQTBvNXhYT2JTVHNDNDQ2MzcrN1Y4Y25xM3dBbVlCSFQwMzNG?=
 =?utf-8?B?REdDclpvd0F4U1Q3TVpLam5MUHBReHB1cHB2UHFXSHVhU0dXc3VPb01aSGtv?=
 =?utf-8?B?TjFoM3Iyb3Jsc2kzclViVVdHam1lTU45aDkwaU5tWGtUQzFBSkozZkNFVU9I?=
 =?utf-8?B?T1N6QjhvSVNVQ0FmOWZQQThoaTBCMTFhY3pkSUZ4SklTRHk4RGdaU3JUMzU1?=
 =?utf-8?B?SmNJSmV5bkI5dFFaeU1qN3VQdGg2ZlNQV2NLeDBoQTVjWVZiV2NWSzl2VC9E?=
 =?utf-8?B?N2dHWEYrZ3hJTGNXaFlUdFJoMnV4NjNSc3pqY054aVBRYnV5MS9HZnc2ZnA0?=
 =?utf-8?B?dXFWbFZxdmRDU0pJd2tKRU9FTnRZakw0RDk4QVhib200WFJnNUpyUnl6WWNY?=
 =?utf-8?B?d1hXRUFvdjVhWWxUdXlFRWRwVjNiQUFEaCtBb29qNjIyMzRPeWUzajRQRUk1?=
 =?utf-8?Q?fMH52jjqmwX6SCV8=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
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
	TO7ziXjbF/62SZpsTN78HqvGtBVHrdd45t5JXGkQYWdKL5tYirqfUFsV27WWq6Q5VMYr6z9HmGq25PrD3CnxmEzTqmtcs6WRgPKoyCc7+2J54zAtN3LsbNAIxzUi7HMKL/TUDFg2dIYCyqObbUl6CtS3tl7eQGWmrpQEzRt9/oqh8hw1VGbyTmgDAfjT210npPUaLIyCUY3wF38LTxoexV+j1aqkJEStn437Zkjm8Nb4m6zWQm1PFq1pYdjsLh4amLedOV4jwxEfhvTiL0JMP1Ea7ah5TraGZC4wYDizPk2Uq9BKwbsfMBnK3qJcUNETJBFk5SGFqPPqvWrZC5ZU0Q==
X-OriginatorOrg: fujitsu.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYKPR01MB884413.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 12a18a8b-c22e-48c0-67b9-08df55ca65ec
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 07:59:49.1290
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a19f121d-81e1-4858-a9d8-736e267fd4c7
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 0+D7ItubYwo0TNpP3zlFfHDRqbzWAHurXxsapiKsRpvZo5Y6j/IuF18vhKj8ja0zLAfhHFNfYBnh2ZPodzNFFGLnhtDIF4KyOOUbSO/uOIM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSZPR01MB6766

PiBTdWJqZWN0OiBbUEFUQ0ggdjQgMC81XSBhcm02NDogQWRkIHdvcmthcm91bmRzIGZvciBGVUpJ
VFNVLU1PTkFLQSBDUFUNCj4gDQo+IFRoaXMgc2VyaWVzIGFkZHMgd29ya2Fyb3VuZHMgZm9yIHRo
ZSBGVUpJVFNVLU1PTkFLQSBDUFUuDQo+IFVuZm9ydHVuYXRlbHksIGFub3RoZXIgZXJyYXR1bSBo
YXMgYmVlbiBmb3VuZCBzaW5jZSB2MiBhbmQNCj4gSSBhZGRlZCBwYXRjaCA1IGZvciB0aGlzIG5l
dyB3b3JrYXJvdW5kLg0KPiAgLSBQYXRjaCAxIC4uLiBBZGQgdGhlIEZVSklUU1UtTU9OQUtBIENQ
VSB0eXBlIGRlZmluaXRpb24NCj4gIC0gUGF0Y2ggMiAuLi4gQWRkIGEgd29ya2Fyb3VuZCBmb3Ig
VExCSSBvcGVyYXRpb24NCj4gIC0gUGF0Y2ggMyAuLi4gQWRkIGEgd29ya2Fyb3VuZCBmb3IgcGVy
ZiBvcGVyYXRpb24NCj4gIC0gUGF0Y2ggNCAuLi4gQWRkIGEgd29ya2Fyb3VuZCBmb3IgR0lDIG9w
ZXJhdGlvbg0KPiAgLSBQYXRjaCA1IC4uLiBBZGQgYSB3b3JrYXJvdW5kIGZvciBXRkUgb3BlcmF0
aW9uDQo+IA0KPiBBbHRob3VnaCB0aGVzZSB3b3JrYXJvdW5kcyBkbyBub3QgZGVwZW5kIG9uIGVh
Y2ggb3RoZXIgZnVuY3Rpb25hbGx5LA0KPiBJIGhhdmUgY29tYmluZWQgdGhlbSBpbnRvIG9uZSBz
ZXJpZXMgYmVjYXVzZSBwYXRjaCAyLTUNCj4gdXNlIHRoZSBDUFUgdHlwZSBkZWZpbml0aW9uIGFk
ZGVkIGJ5IHRoZSBmaXJzdCBwYXRjaCwNCj4gYW5kIGFsbCB0aGUgd29ya2Fyb3VuZHMgdXBkYXRl
IHNpbGljb24tZXJyYXRhLnJzdC4NCj4gDQo+IElmIHByZWZlcnJlZCwgSSB3aWxsIHJlc2VuZCB0
aGVtIGFzIHNlcGFyYXRlIHBhdGNoZXMuDQoNCkdlbnRsZSBwaW5nIG9uIHRoaXMgc2VyaWVzLg0K
QW55IGZlZWRiYWNrIHdvdWxkIGJlIGFwcHJlY2lhdGVkLg0KDQpSZWdhcmRzLA0KVG9tb2hpcm8g
TWlzb25vDQoNCj4gDQo+IENoYW5nZXMgaW4gdjQ6DQo+IC0gQWRkcmVzcyBTYXNoaWtvIHJldmll
dywgc2VlIGVhY2ggY29tbWl0cyBmb3IgdGhlIGRldGFpbHMNCj4gIC0gUmV3b3JrIFRMQkkgd29y
a2Fyb3VuZChwYXRjaCAyKQ0KPiAgLSBGaXggYnVpbGQgZXJyb3IgaW4gR0lDIHdvcmthcm91bmQo
cGF0Y2ggNCkNCj4gLSBMaW5rIHRvIHYzOg0KPiBodHRwczovL2xvcmUua2VybmVsLm9yZy9yLzIw
MjYxMTE5LW1vbmFrYS1maXgtZm9yLXVwc3RyZWFtLXYzLTAtMDU3ZGY0ZDJjYTNjQGZ1aml0c3Uu
Y29tDQo+IA0KPiBDaGFuZ2VzIGluIHYzOg0KPiAgLSBBZGQgbmV3IHdvcmthcm91bmQgZm9yIFdG
RSBhcyBwYXRjaCA1DQo+ICAtIEFkZHJlc3MgcmV2aWV3IGNvbW1lbnRzIGluIHBhdGNoIDItNC4N
Cj4gICAgRXNwZWNpYWxseSBub3cgcGF0Y2ggMiBkaXNhYmxlcyBUTEJJIHJhbmdlIG9wZXJhdGlv
bnMgb24gTU9OQUtBIENQVS4NCj4gICAgU2VlIGVhY2ggY29tbWl0cyBmb3IgdGhlIGRldGFpbHMN
Cj4gIC0gQWRkIEFja2VkLWJ5IGJ5IE1hcmsgaW4gcGF0Y2ggMQ0KPiAgLSBSZWJhc2VkIG9uIDcu
NC1yYzMNCj4gIC0gTGluayB0byB2MjoNCj4gaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvci8yMDI2
MTAxNi1tb25ha2EtZml4LWZvci11cHN0cmVhbS12Mi0wLWZjN2VkZTdmOWY0OEBmdWppdHN1LmNv
bQ0KPiANCj4gQ2hhbmdlcyBpbiB2MjoNCj4gIC0gQWRkcmVzcyByZXZpZXcgY29tbWVudHMgaW4g
cGF0Y2ggMi00LiBTZWUgZWFjaCBjb21taXRzIGZvciB0aGUgZGV0YWlscw0KPiAgLSByZWJhc2Vk
IG9uIDcuMy1yYzcNCj4gIC0gTGluayB0byB2MToNCj4gaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcv
ci8yMDI2MTAwMi1tb25ha2EtZml4LWZvci11cHN0cmVhbS12MS0wLTRhZWMwYjBjYmUzNEBmdWpp
dHN1LmNvbQ0KPiANCj4gU2lnbmVkLW9mZi1ieTogVG9tb2hpcm8gTWlzb25vIDxtaXNvbm8udG9t
b2hpcm9AZnVqaXRzdS5jb20+DQo+IC0tLQ0KPiBLb2hlaSBFbmp1ICgxKToNCj4gICAgICAgaXJx
Y2hpcC9naWN2MzogQWRkIHdvcmthcm91bmQgZm9yIEZVSklUU1UtTU9OQUtBIEVycmF0dW0gRSMw
MzAwMDMNCj4gDQo+IFRvbW9oaXJvIE1pc29ubyAoNCk6DQo+ICAgICAgIGFybTY0OiBjcHV0eXBl
OiBBZGQgRlVKSVRTVSBNT05BS0EgZGVmaW5pdGlvbg0KPiAgICAgICBhcm02NDogdGxiOiBBZGQg
dGxiaSB3b3JrYXJvdW5kIGZvciBGVUpJVFNVLU1PTkFLQSBFcnJhdHVtIEUjMDMwMDAxDQo+ICAg
ICAgIHBlcmY6IGFybV9wbXU6IEFkZCB3b3JrYXJvdW5kIGZvciBGVUpJVFNVLU1PTkFLQSBFcnJh
dHVtIEUjMDMwMDAyDQo+ICAgICAgIGFybTY0OiBBZGQgd29ya2Fyb3VuZCB0byByZXBsYWNlIFdG
RSB3aXRoIE5PUCBmb3IgRlVKSVRTVS1NT05BS0EgRXJyYXR1bSBFIzAzMDAwNA0KPiANCj4gIERv
Y3VtZW50YXRpb24vYXJjaC9hcm02NC9zaWxpY29uLWVycmF0YS5yc3QgfCAgOCArKysrDQo+ICBh
cmNoL2FybTY0L0tjb25maWcgICAgICAgICAgICAgICAgICAgICAgICAgIHwgNTggKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysNCj4gIGFyY2gvYXJtNjQvaW5jbHVkZS9hc20vYXNzZW1ibGVy
LmggICAgICAgICAgfCAgNCArKw0KPiAgYXJjaC9hcm02NC9pbmNsdWRlL2FzbS9iYXJyaWVyLmgg
ICAgICAgICAgICB8ICAzICstDQo+ICBhcmNoL2FybTY0L2luY2x1ZGUvYXNtL2NtcHhjaGcuaCAg
ICAgICAgICAgIHwgIDQgKy0NCj4gIGFyY2gvYXJtNjQvaW5jbHVkZS9hc20vY3B1Y2Fwcy5oICAg
ICAgICAgICAgfCAgNiArKysNCj4gIGFyY2gvYXJtNjQvaW5jbHVkZS9hc20vY3B1dHlwZS5oICAg
ICAgICAgICAgfCAgMiArDQo+ICBhcmNoL2FybTY0L2tlcm5lbC9jcHVfZXJyYXRhLmMgICAgICAg
ICAgICAgIHwgMzIgKysrKysrKysrKysrKysrKw0KPiAgYXJjaC9hcm02NC9rZXJuZWwvY3B1ZmVh
dHVyZS5jICAgICAgICAgICAgICB8IDE3ICsrKysrKysrKw0KPiAgYXJjaC9hcm02NC90b29scy9j
cHVjYXBzICAgICAgICAgICAgICAgICAgICB8ICAzICsrDQo+ICBkcml2ZXJzL2lycWNoaXAvaXJx
LWdpYy12My5jICAgICAgICAgICAgICAgIHwgMzUgKysrKysrKysrKysrKysrKysNCj4gIGRyaXZl
cnMvcGVyZi9hcm1fcG11LmMgICAgICAgICAgICAgICAgICAgICAgfCAxMyArKysrKysrDQo+ICAx
MiBmaWxlcyBjaGFuZ2VkLCAxODIgaW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkNCj4gLS0t
DQo+IGJhc2UtY29tbWl0OiBiNmE5ZmEzNGNlNDE4N2NiNjlkM2M1ODhhNGJiZmZjMzFjZTVkYjhm
DQo+IGNoYW5nZS1pZDogMjAyNjEwMDItbW9uYWthLWZpeC1mb3ItdXBzdHJlYW0tNjgwODAxZGVh
OTJmDQo+IA0KPiBCZXN0IHJlZ2FyZHMsDQo+IC0tDQo+IFRvbW9oaXJvIE1pc29ubyA8bWlzb25v
LnRvbW9oaXJvQGZ1aml0c3UuY29tPg0KDQo=
