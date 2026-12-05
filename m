Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.65.3
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796436803;
	b=tKmPuwIuUo1hZg34yCWIzn8fz65lYsaZ7SXmeKg2JK0MdvACx1TxTjyNOQkWXGHZWGNx
	 hz8fFzSQkg2Msi03SwI5Ta5htVaITHI4BS1Ls25kjv7bo7+ObB3106wNcCj/amrhmL3EZ
	 ntAGo/6DFL5unmAQE+rsYkS9m1VRnYjVdBPihI8zj7xBMyLGnryRi9yiZ0PeLmiqyrHs/
	 /LM/wD+eWThGOHiEc4rgjT/ip3do9o8BSNYDquTnZwTsT9nAk6we/Z8ImvfybvMLW2hQ9
	 xsaK399jLCMOBCHciCw4GFLS1ytk/scUVPxOV6O3yjChEfboGrIdMfUBUFbfgvvjBmQ==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796436803;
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
	bh=A53U2KkSPO7nFPukDDkT/SzqzrZRnOl8K8+k4o5lG9k=;
	b=gRZj7dO/qkTlR/1fCWHuTTBIXgjb8b1ObFOZPAHAg/2buh9lvqE9eaOhGtVOmeLz12b0
	 Rz9INOV2a7dBozxwNJ0ofiyoXwlfQAnBkGfEmtYoIkYu6ax5u8F2RdJFOKXVRjQwNjonv
	 Q8cEnJgNaLDNW/f0u7aN4r0mygUYFKyNsYnSfophsI3jip9W3qPWdBYn3xwB/0MAy/tnL
	 +fq47fLaBxldJ2qQOYdCD0yviMQQ9I67So883lQIGS1HC2M8iDyZlQJ69/qYfVAR/ZQ48
	 BqU9UoSWxudKVncWxaPyMRhu1652QXGaKdd1fwvLqgtfFeNxfcFj5j7zUl7z0mCavQA==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=L9pdjnHl;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=L9pdjnHl;
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.65.3
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011003.outbound.protection.outlook.com [52.101.65.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86C23606A322;
	Sat,  5 Dec 2026 02:13:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86C23606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=L9pdjnHl;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=L9pdjnHl
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=oPT1vCzOgI/JEKg9njZrTSNqtHFw+xAG4qyllzCuQ64flcLs/ymNw48RMDnXWX0983/8fmmiokrocBO6eUTc0Ceb2Mtf240gmSHsQmGFGfGfjvvxYQEMsxcIJhEvwSxglW4M/gHJ5tcNEY1BqoKhzxrUYcrMTNaZT/22XHu9HBzg/bPMksiIzny1lWy4YdJVg0X+s+cllXdRP0rvLWc+mU+Oo15PCIL7yTfkgpUJ3pUFB90wTmal0LeeCNryc6eSj/026HGTU40Q8rjXvTYsEzpa4zfC8aB0/kFihcQYNgDREjthgh12xRO5ylqN5edsPAnZpryCFS0F79J6jqmLDg==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=A53U2KkSPO7nFPukDDkT/SzqzrZRnOl8K8+k4o5lG9k=;
 b=hPtJ9ZOmZgquvD9fCAaY8RQWfu8zXyjqyTUSO5YYEgHXt0MGALhFgt3ymo66B3IW5H/jJuVLPH2OT9gWZsnb1ze/MXP/4xtZK3yrfKEgONaihPpMYmBVsLo/2EnSxfaIOi/qmjiHDr+vfg4RYZOSntPRDfdRKlXNpWe50RFzrmvrw300Ei6QHAvxdb6nh5Bwp1OqTnhlxd8GseH4PeXQpI3YSQBev3sIFlb9AYLhsQboFW+fOknbHNnZVd1vIRWp39ljz1vpWYser5GgDs1GkdsudAATISG9zQ4idfBV3gBivDkGQQyOpKNDUQTuQhDRgkslMkN9X06st45txqIItA==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=arm.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=arm.com;
 dkim=pass (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=A53U2KkSPO7nFPukDDkT/SzqzrZRnOl8K8+k4o5lG9k=;
 b=L9pdjnHlp+vfMzKC1IU2eLrPIfeD5uQvwl/P5C8uywfNxx/VZuBTYMbKArJxMMaobKCfGHAfQjfh6AF8ENWKZK3Pz4DqgdJX1f6GRsUpn7ELfnrQoyc8D2cQgGdNIqi8Ey4OfqFGzuoF8M5neJzmY+Y5p6+yaF/0jFDAJ/EqlwE=
Received: from DU6P191CA0072.EURP191.PROD.OUTLOOK.COM (2603:10a6:10:53e::25)
 by DU0PR08MB7883.eurprd08.prod.outlook.com (2603:10a6:10:3b1::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 02:13:17 +0000
Received: from DU2PEPF00028CFC.eurprd03.prod.outlook.com
 (2603:10a6:10:53e:cafe::a2) by DU6P191CA0072.outlook.office365.com
 (2603:10a6:10:53e::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Sat, 5
 Dec 2026 02:13:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 DU2PEPF00028CFC.mail.protection.outlook.com (10.167.242.180) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Sat, 5 Dec 2026 02:13:16 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=w5e7O1veFDSrzmwwJ3QtPpUD0PO97uFN5Te7bVmn16dx2sV2DzlV+32Hqp7l1a3gZSrs76g0uK1/WCObCb1oWBzyE6YHy+CpibT497Dt633a0H6WtzuywQ2OB+MzQZKmdmbNeWh5oUhRyfznVQGREvYuCVpwB+REElsGCtenkFVp7+QBZevsLgQTohlj0dwEF1TgyM2JeU7ERIix7e4TCiR0R3aXCTPpT6M0BZ8besOSNh4H9JajiVIE8PO9n3uKsdh6/9K6Dt3DwxN7I0YxlKWapuWQsIJZvliSAphB0yq21kVWciREWKd9jzcRkDUOdnSsQX6WHwTMmNMK9Otfpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=A53U2KkSPO7nFPukDDkT/SzqzrZRnOl8K8+k4o5lG9k=;
 b=ac1G9miKECkoFSihSSR03bGu9foQSgCyOSsSdstW9ajBAW41N1MUbYminTUorSJjEWCpiUxOCMP3C4NYVORtxvRKgQRQMz1E8Jm85ORiu+NUQKhbOvETZ0MPJsf+f+vktZFkKnRURaEtnQfJNeGjkil9YIYZSIBNOXvyFPhWn801nny9Boka2l9MF91cuxsZSYk1zwHbBJJnrRwkF+VZ0Po1MsNt1vlXs6gX3OLn1nn05/TWtI1NzQIoMraxICtBspA+x9G5vsw4tnif/rFfhXYlc2b4lwKzOSq1kcE12HqzXBarJTZA8DMeEnPJXuK7CUgfGEo3n/G2xAU7Fa1pEQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=A53U2KkSPO7nFPukDDkT/SzqzrZRnOl8K8+k4o5lG9k=;
 b=L9pdjnHlp+vfMzKC1IU2eLrPIfeD5uQvwl/P5C8uywfNxx/VZuBTYMbKArJxMMaobKCfGHAfQjfh6AF8ENWKZK3Pz4DqgdJX1f6GRsUpn7ELfnrQoyc8D2cQgGdNIqi8Ey4OfqFGzuoF8M5neJzmY+Y5p6+yaF/0jFDAJ/EqlwE=
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com (2603:10a6:20b:605::22)
 by MI9PR08MB328067.eurprd08.prod.outlook.com (2603:10a6:290:d4::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 02:12:43 +0000
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155]) by AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155%6]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 02:12:43 +0000
From: Justin He <Justin.He@arm.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "kvmarm@lists.linux.dev" <kvmarm@lists.linux.dev>, "kvm@vger.kernel.org"
	<kvm@vger.kernel.org>, Oliver Upton <oupton@kernel.org>, Marc Zyngier
	<maz@kernel.org>, nd <nd@arm.com>
Subject: RE: [PATCH v2 1/2] KVM: arm64: Don't load hardware vCPU state before
 first run
Thread-Topic: [PATCH v2 1/2] KVM: arm64: Don't load hardware vCPU state before
 first run
Thread-Index: AQHdg880sJpdT+6BWEexa6DynKuYrbdMnuSAgAEUH1A=
Date: Sat, 5 Dec 2026 02:12:43 +0000
Message-ID:
 <AS2PR08MB97863775D430683A79395F59F7492@AS2PR08MB9786.eurprd08.prod.outlook.com>
References: <20261204090914.459990-1-justin.he@arm.com>
 <20261204090914.459990-2-justin.he@arm.com>
 <sashiko-outbox-249528@kernel.org>
In-Reply-To: <sashiko-outbox-249528@kernel.org>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic:
	AS2PR08MB9786:EE_|MI9PR08MB328067:EE_|DU2PEPF00028CFC:EE_|DU0PR08MB7883:EE_
X-MS-Office365-Filtering-Correlation-Id: 235c6add-8a6a-476b-088b-08df5275533b
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|4143699003|11063799006|6133799003|261009223027099003|18002099003|22082099003|10067099003|261021121427099003|261102123227099003|56012099006|261028144727099003|261026121527099003|261022105027099003|261026140227099003|38070700021;
X-Microsoft-Antispam-Message-Info-Original:
 aKJurryURnLE2kaAMgc+IhS9ctZGRD/STVFbOKWyTvBky51gZEIsRHx8gQjzbEw+t5icxMIL4Ec6g4a8DAM6P8qITZQQJ521BVKz+2IYQmMxme2LnqTPHNAMeBoOljbWBRptIhV+l5M1reFZPdA8fO4mS/zO9uLfCFChaRILrtIn77Gz0zYJwQmU7j/pIfLaeKFv3uWaeWpn3KG86Gv0Lgzow50Xm5oQDSWvjDY2DWikgnb+ee56c8V44Qy2XJ/iYcqyathwAP6mlntdE9PL7EQT/uKrELyACdQl6/uDYMKlgNBDtXI4tT4hIESVcnKLzDHHReFzqkqNfVrB1KkxVFVXSxW4TuR3eCo9eQe+7ITfPzvVFvr+ie4aFg5MuzWdnu4Zdt3I9LEl92dRVaL0kPCgArGF5lAMFAjYt4qZ7EFeefx8N612F1MPKSEoPnat4Aj0a9ifwfVL3FRW44YtwagThbAvCYPDrzMOuiIusJ1L7Vv35M9pkZNy5hhoB5E6eYzjC24FNJKlnRJ2r7N1+5b9sOW10zP7elIbrdjhmcjKzVXAhAuGvp1Ceziwr4Vw6DUlN2sMVtnP2ZvUX1RiVPnOlNwJia8ROZDvewHFJYEVp+eUGZe7wGVjKXy11y7N5gib3WhMkJjLgRel1W+l0UFddZpJC8K6gJVWamOh1tM=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS2PR08MB9786.eurprd08.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(4143699003)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(10067099003)(261021121427099003)(261102123227099003)(56012099006)(261028144727099003)(261026121527099003)(261022105027099003)(261026140227099003)(38070700021);DIR:OUT;SFP:1101;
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
 lVFAC5OYkESrn4Um8hsrqWDLFVPE5iO0W20ZYplGlYJ4NdpNBmr2SbvS2f9x8kwUuk3n8Dfuy4epbkqM9VSdGq4BRU3OGrw62Xs/YRTF7DhWm9SAth2sGBA+gF2xQb7ADHGbDSQ+Uz9s4NDHgVram3PUi8+OHe6GnIv+opscymd8mPsro/oMM1aZLoPJhSv1ODVaTEl37Tkef0XGCJTuVnouAOf+yDDVLNiPuXWok92LasTTTEJD++wZtljc70fRYP48C+ev7z2XP5/5es1XXpHWlRGIGJLxO38SD8V2vCRTfdQyaMnxB7o8on7XRC/l4F+2WgT/HQ8hNtv0UeDXQw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI9PR08MB328067
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 DU2PEPF00028CFC.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	47d87bdf-93ac-4229-9036-08df52753f1d
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|14060799003|376014|82310400026|35042699022|10067099003|56012099006|261102123227099003|261022105027099003|261026140227099003|261026121527099003|261028144727099003|261021121427099003|261009223027099003|18002099003|22082099003|11063799006|4143699003|6133799003|13003099007;
X-Microsoft-Antispam-Message-Info:
	XB3mjQ6FBvtA6GfXB/DBiCYIRgUu4NnMxfq2h88lUgLk0/AFxtDXdWtSK59qK4ASyCbEt/F/y5p93EEiePe1Tu7/socvosec3spvqfv/BD/o9aRVyKBEfhAQMaWe/eMQ03j/YalopSrE93ZbvRLc10pY8KRo1AvsLLvzj6suWsSC/9OqzaGSldYZltyjfKlyucH7nDAM24mABxgSAAb+E/pYkesa76SDql3y34yecHY6eDVPaiZPeNG3SOMBcr5Ty2Q8p4QxlXFC1jgDbDrZjABB31HG3knOV5aKi1cihd5RO5BiiYIWjgDWo9QqztoweYqVZfJhUnkIRqo9Hc39vRTd8s6iB0V2IU4mpBqeWPlziWGv8nhKJCQ8R8cuJDUIi5/aTp+7JkG/lw2ZQFc0M+qK/bcfIIvjvAl7PXd9DimM6TXWsfmOuklKsLTbca61Y1PbDnnx1Ul3TAC7MGegscyQMlB47ep1S4te6aEryGiNPBeClvpFb9gu6Fi5dpT6Ig7KCG0l0qLinbuKd1dU9mqoaw8w2kpnClV3yTcmqfm3YZ3738X/ULgh9NUf8w/06Be/R6UBkdoa/vqJgi4gkG+4r4w2aTunv0T4NdAiZOEMBEnNMy2cxhVqL0E99hl3+DJ2dhxZiMrUps3zuEJ6Lg==
X-Forefront-Antispam-Report:
	CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(14060799003)(376014)(82310400026)(35042699022)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021121427099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(4143699003)(6133799003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Rvy4Ld+Bd4s4MetmW1N/30nBGI0/4w3eT/4Gkp3+Q9qWMNa11JBk8gaKtEDrbQJ4y0T8ZlfaIs3B75Cl1NqTQeUONDmtwzLh2KQOaHpTggfxKFB57yIj27fXRxpmD7ICKreH3jK6ztFLLO6DPJAEWR0+a65wPOlB8U5AFUV450J/jFz2ltgXi3i20Y8VJ9N35BqJEq1VJISmGl2arGOArYg2xZqbepXdCWzx9+Y9cpBgWylZIESvqb6SG2eeREVP/3kqfdidXeC8f205b+MBpDJuFRZRl5PMxjRlcgqg8vdhelYgY/97J8hT6a6ROsSVI9UDxZjxzCtuKKXYguxkr7EiGUlzN4jOmgMCjFy6Es4fGCPmwIjS+P45lT8VFMMeOovze21U9JLAWFHqyO5N3FfrrrAXZb6HvrstK0ylQiZo8gijuGv14e8nnPiHEysZ
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 02:13:16.9817
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 235c6add-8a6a-476b-088b-08df5275533b
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DU2PEPF00028CFC.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR08MB7883

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogc2FzaGlrby1ib3RAa2Vy
bmVsLm9yZyA8c2FzaGlrby1ib3RAa2VybmVsLm9yZz4NCj4gU2VudDogRnJpZGF5LCBEZWNlbWJl
ciA0LCAyMDI2IDU6MzkgUE0NCj4gVG86IEp1c3RpbiBIZSA8SnVzdGluLkhlQGFybS5jb20+DQo+
IENjOiBrdm1hcm1AbGlzdHMubGludXguZGV2OyBrdm1Admdlci5rZXJuZWwub3JnOyBPbGl2ZXIg
VXB0b24NCj4gPG91cHRvbkBrZXJuZWwub3JnPjsgTWFyYyBaeW5naWVyIDxtYXpAa2VybmVsLm9y
Zz4NCj4gU3ViamVjdDogUmU6IFtQQVRDSCB2MiAxLzJdIEtWTTogYXJtNjQ6IERvbid0IGxvYWQg
aGFyZHdhcmUgdkNQVSBzdGF0ZQ0KPiBiZWZvcmUgZmlyc3QgcnVuDQo+IA0KPiBUaGFuayB5b3Ug
Zm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNoaWtvIEFJIHJldmlldyBmb3VuZCAxIHBvdGVudGlh
bA0KPiBpc3N1ZSB0byBjb25zaWRlcjoNCj4gLSBbSGlnaF0gS1ZNOiBhcm02NDoga3ZtX2luamVj
dF9uZXN0ZWQoKSBsZWFrcyBWSEUgUE1VIHN0YXRlIGJlZm9yZQ0KPiAgIGZpcnN0IEtWTV9SVU4N
Cj4gLS0NCihTaWdoLCBJIGhvcGUgbWFpbnRhaW5lci9yZXZpZXdlciBoYXZlbuKAmXQgc3RhcnRl
ZCB0byByZXZpZXcgdGhpcyB2Mi4gDQpUaGUgdjMgaXMgY29taW5nIHNvb24uIFRoYW5rcyB0byBT
YXNoaWtvIEFJJ3MgZm9yIHRoZSByZXZpZXcuIPCfmIopDQoNClRoZSBWSEUgUE1VIEVMMCBjb3Vu
dGVyIGZpbHRlcmluZyBsZWFrIGlzIHZhbGlkOiBpZiB1c2Vyc3BhY2UgaW5pdGlhbGlzZXMNCnRo
ZSBQTVUgYmVmb3JlIHRoZSBmaXJzdCBLVk1fUlVOLCBrdm1fcG11X25lc3RlZF90cmFuc2l0aW9u
KCkgY2FsbHMNCmt2bV92Y3B1X3BtdV9yZXN0b3JlX2d1ZXN0KCksIHdoaWxlIGt2bV9hcmNoX3Zj
cHVfcHV0KCkgbm93IHNraXBzDQprdm1fdmNwdV9wbXVfcmVzdG9yZV9ob3N0KCkuDQoNCk5vdGUg
dGhhdCB0aGUgb3ZlcmZsb3dfd29yayBOVUxMIGRlcmVmZXJlbmNlIHBhcnQgZG9lcyBub3QgYXBw
bHksIHNpbmNlDQprdm1fcG11X25lc3RlZF90cmFuc2l0aW9uKCkgYWxyZWFkeSByZXR1cm5zIGVh
cmx5IHdoZW4NCiF2Y3B1LT5hcmNoLnBtdS5jcmVhdGVkLCBhbmQgdmNwdS0+YXJjaC5wbXUuY3Jl
YXRlZCBpcyBvbmx5IHNldCBhZnRlcg0KaW5pdF9pcnFfd29yaygmdmNwdS0+YXJjaC5wbXUub3Zl
cmZsb3dfd29yaywgLi4uKSBpbiBrdm1fYXJtX3BtdV92M19pbml0KCkuDQoNCkd1YXJkaW5nIGt2
bV9wbXVfbmVzdGVkX3RyYW5zaXRpb24oKSB3aXRoICF2Y3B1X2hhc19ydW5fb25jZSh2Y3B1KSBm
aXhlcw0KdGhlIFZIRSBQTVUgc3RhdGUgbGVhayBhbmQgYXZvaWRzIGNyZWF0aW5nIHBlcmYgZXZl
bnRzIGJlZm9yZSB0aGUgZmlyc3QNCnJ1bi4gSSdsbCBpbmNsdWRlIHRoaXMgaW4gdjMuDQoNCl9f
X8KgDQpCZXN0IFJlZ2FyZHMsDQpKaWEgSGUgKEp1c3RpbikNCg0KPiANCj4gY29tbWl0IGY0NDdl
NDI3NzlmZThiY2VjYWE0ZjZhYTYyOThmNzNlZThlODljZjkNCj4gQXV0aG9yOiBKaWEgSGUgPGp1
c3Rpbi5oZUBhcm0uY29tPg0KPiANCj4gS1ZNOiBhcm02NDogRG9uJ3QgbG9hZCBoYXJkd2FyZSB2
Q1BVIHN0YXRlIGJlZm9yZSBmaXJzdCBydW4NCj4gDQo+IFRoaXMgY29tbWl0IHNraXBzIHRoZSBh
cmNoIHZjcHVfbG9hZCgpIGFuZCB2Y3B1X3B1dCgpIGNhbGxiYWNrcyB1bnRpbA0KPiB2Y3B1X2hh
c19ydW5fb25jZSgpIGlzIHRydWUsIGFuZCB1cGRhdGVzIFZIRSdzIGVudGVyX3ZtaWRfY29udGV4
dCgpIHRvDQo+IGNoZWNrIGhvc3RfY3R4dC0+X19oeXBfcnVubmluZ192Y3B1IGluc3RlYWQgb2Yg
a3ZtX2dldF9ydW5uaW5nX3ZjcHUoKS4NCj4gDQo+ID4gZGlmZiAtLWdpdCBhL2FyY2gvYXJtNjQv
a3ZtL2FybS5jIGIvYXJjaC9hcm02NC9rdm0vYXJtLmMNCj4gPiBpbmRleCAxNTdiZjRiODEyMDIw
Li43MjAzNjc4NjhmNmM4IDEwMDY0NA0KPiA+IC0tLSBhL2FyY2gvYXJtNjQva3ZtL2FybS5jDQo+
ID4gKysrIGIvYXJjaC9hcm02NC9rdm0vYXJtLmMNCj4gDQo+IFsgLi4uIF0NCj4gDQo+ID4gQEAg
LTg2Miw4ICs4NzIsMTEgQEAgc3RhdGljIHZvaWQgcGt2bV92Y3B1X3B1dChzdHJ1Y3Qga3ZtX3Zj
cHUgKnZjcHUpDQo+ID4NCj4gPiAgdm9pZCBrdm1fYXJjaF92Y3B1X3B1dChzdHJ1Y3Qga3ZtX3Zj
cHUgKnZjcHUpDQo+ID4gIHsNCj4gPiAtCXZjcHUtPmFyY2gudmNwdV9vcHMtPnZjcHVfcHV0KHZj
cHUpOw0KPiA+IC0JdmNwdV9jbGVhcl9vbl91bnN1cHBvcnRlZF9jcHUodmNwdSk7DQo+ID4gKwlp
ZiAobGlrZWx5KHZjcHVfaGFzX3J1bl9vbmNlKHZjcHUpKSkgew0KPiA+ICsJCXZjcHUtPmFyY2gu
dmNwdV9vcHMtPnZjcHVfcHV0KHZjcHUpOw0KPiA+ICsJCXZjcHVfY2xlYXJfb25fdW5zdXBwb3J0
ZWRfY3B1KHZjcHUpOw0KPiA+ICsJfQ0KPiA+ICsNCj4gPiAgCXZjcHUtPmNwdSA9IC0xOw0KPiA+
ICB9DQo+IA0KPiBbU2V2ZXJpdHk6IEhpZ2hdDQo+IENhbiBza2lwcGluZyB2Y3B1X29wcy0+dmNw
dV9wdXQoKSBoZXJlIGxlYWsgVkhFIFBNVSBFTDAgY291bnRlciBmaWx0ZXJpbmcNCj4gb24gdGhl
IGhvc3QgQ1BVIHdoZW4gS1ZNX1NFVF9WQ1BVX0VWRU5UUyBpbmplY3RzIGEgbmVzdGVkIGV4Y2Vw
dGlvbg0KPiBiZWZvcmUNCj4gdGhlIGZpcnN0IEtWTV9SVU4/DQo+IA0KPiBXaGVuIEtWTV9TRVRf
VkNQVV9FVkVOVFMgaW5qZWN0cyBhIG5lc3RlZCBTRXJyb3IgKGUuZy4gZnJvbSBMMiBFTDFoIHdp
dGgNCj4gSENSX0VMMi5BTU8gYW5kIHRoZSBjeWNsZSBjb3VudGVyIGVuYWJsZWQgaW4gUE1DTlRF
TlNFVF9FTDApLA0KPiBrdm1faW5qZWN0X25lc3RlZCgpIHN0aWxsIGNhbGxzIGt2bV9wbXVfbmVz
dGVkX3RyYW5zaXRpb24oKSB1bmNvbmRpdGlvbmFsbHkNCj4gd2hlbmV2ZXIga3ZtX3ZjcHVfaGFz
X3BtdSh2Y3B1KSBpcyB0cnVlLg0KPiANCj4ga3ZtX3BtdV9uZXN0ZWRfdHJhbnNpdGlvbigpIGNh
bGxzIGt2bV9wbXVfY3JlYXRlX3BlcmZfZXZlbnQoKSBhbmQNCj4ga3ZtX3ZjcHVfcG11X3Jlc3Rv
cmVfZ3Vlc3QoKSwgbW9kaWZ5aW5nIHRoZSBwaHlzaWNhbCBWSEUgUE1VIEVMMCBmaWx0ZXINCj4g
cmVnaXN0ZXJzLiAgQmVjYXVzZSBrdm1fYXJjaF92Y3B1X3B1dCgpIG5vdyBza2lwcyB2Y3B1X29w
cy0+dmNwdV9wdXQoKSBhbmQNCj4ga3ZtX3ZjcHVfcG11X3Jlc3RvcmVfaG9zdCgpLCBob3N0IEVM
MCBQTVUgZmlsdGVyaW5nIGlzIG5ldmVyIHJlc3RvcmVkLg0KPiANCj4gSW4gYWRkaXRpb24sIGt2
bV9wbXVfY3JlYXRlX3BlcmZfZXZlbnQoKSBydW5zIGJlZm9yZQ0KPiBrdm1fYXJtX3BtdV92M19p
bml0KCkNCj4gaW5pdGlhbGl6ZXMgdmNwdS0+YXJjaC5wbXUub3ZlcmZsb3dfd29yaywgc28gYW4g
Tk1JIG92ZXJmbG93IG9uIHRoZSBsZWFrZWQNCj4gZXZlbnQgbWFrZXMga3ZtX3BtdV9wZXJmX292
ZXJmbG93KCkgcXVldWUgYW4gdW5pbml0aWFsaXplZCBpcnFfd29yayBhbmQNCj4gdHJpZ2dlciBh
IE5VTEwgcG9pbnRlciBkZXJlZmVyZW5jZSBpbiBpcnFfd29ya19zaW5nbGUoKS4NCj4gDQo+IEd1
YXJkaW5nIGt2bV9wbXVfbmVzdGVkX3RyYW5zaXRpb24oKSBvbiB2Y3B1X2hhc19ydW5fb25jZSh2
Y3B1KSB3b3VsZA0KPiBhdm9pZA0KPiB0b3VjaGluZyBQTVUgaGFyZHdhcmUgb3IgY3JlYXRpbmcg
cGVyZiBldmVudHMgYmVmb3JlIHRoZSBmaXJzdCBLVk1fUlVOLg0KPiANCj4gLS0NCj4gU2FzaGlr
byBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjA0MDkw
OTE0LjQ1OTk5MC0xLQ0KPiBqdXN0aW4uaGVAYXJtLmNvbT9wYXJ0PTENCg==
