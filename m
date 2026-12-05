Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.66.47
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796436882;
	b=G5n+IF7AcVjVk0Kjbax2F4+QGMzeJY1v6AQ1b0AO2Qg8yIAZJ2b6iEIJNApaBiZ3dOdI
	 KlstHMukcL7W8EINOvmHZpkcHe41w92BDT+Q45PN5vwu/WYkUuHxKhM3Z/zgXzJQaT5Yu
	 tBSa8z/ywYhmiFnsmOPCs4jl0sp/GkzaejyKf+4N+VPPNF2YERmTfw7uNdYtS7gmK+64D
	 udQyfvHwM6F80huX7SIm6AoxeT2euIta+NU2H6httGtotNaOQJvxN89K/g5rFRdCEZknR
	 gzAWnhV42VbHU9bpV4oiiFrviw+9XWkCsLelVZugrGe8FEDbHS9KNFlPUCJZeDoNesg==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796436882;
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
	bh=6DtScXM5R9ruOtzy5jlsXXap6IR+4w7/Jg7i2djh5SI=;
	b=fTqV3x1udOyHryxPKkvS2R+3LJMo5Uyj+HGZZw1G6tMu17t6zZt5/UFdS23U2OX5C5Jz
	 Og8pZ7plE1/GWKFdbwJ6sauDzJ0IKvKbx1yHDBXX0t9h0asjKHD1su0dPHqq/C+WMt0pD
	 qX3u08Qy1bzjekbERdk8YAFiNdfV9kDUgkVwZF3NnkeR35mLC5XvIFc8w8/biIZS4AWeJ
	 IYUuwAGBuzAWn7048gkVr/1PO7CudGttH61avAjHE5BUuFTIT35ajFJmneuuIsp7dkjUg
	 KtD0mbw0eO+LmstKwYWmtqwhObMoPuRTm4XaYhSQKiTkcGmebJOsuj7LzJtzN9W4kKA==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=MdQzdY6y;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=MdQzdY6y;
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.66.47
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012047.outbound.protection.outlook.com [52.101.66.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91EEB606A322;
	Sat,  5 Dec 2026 02:14:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91EEB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=MdQzdY6y;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=MdQzdY6y
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=SCec9pAnBPU9kQAHi6BUyShTzLTRxMIJQC6AwB4VXXDOnyg7ReYk/GxbpmzANQbbqYza8E9w1ioIVEIYLzI+1ynBuZN3e1VyjVlkk+2K3ie/1Gnf2qhCuYKw60b5FuHQ/tscdMQM2ays9Rw2KCCoP4CEPEbY91RDn0NU2QvSSTw21no54zYFMp07+AAvoJrf8RHWrAyGYR7SLR/1Z8XrQajeMGmghnUnVtmK10v1ZDmxAZsl5Hd/ai7zbqu9VT54T3oO5q+kR+oDiIGEcQJfpFO0lUnv8VZfFdk3foNLqhHThJvs+8nj7r4+ow4Ghtwp/B0+IuAd/0w4pXEhf/jilw==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6DtScXM5R9ruOtzy5jlsXXap6IR+4w7/Jg7i2djh5SI=;
 b=esd4Z9u/+XGxKnftrX8gblq2OWSCYmV+PFOrViDpbh4hjIm97wJe0ptZhlHa4aGhSjP66nTUhGWH1ivhJMaeYhtMM9LbEUCKXrmLCdTlCJh4medqgKhkTQc/n9c1xtBbO825Z1kLBqbN9+XyKSzL/yEDxWaD1dDgK28jN8CadU6Y3BdtrvBWwy/wFGRIpng2dN/r8WmX6jdSyAHxlHBvqvEjBgFKbKGgxxtA0SIYEOsUxMQ3as9mZ48V5yjHKhbu88yubByvfap484ygwR7/DoKZOPtDmPA1RdNLyc5nsG6zwIgNvHw6o6UVAYqY62yJf85xAsQ+OtO+gvRtXPJV5w==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=arm.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=arm.com;
 dkim=pass (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6DtScXM5R9ruOtzy5jlsXXap6IR+4w7/Jg7i2djh5SI=;
 b=MdQzdY6yMQkZHuhSEC/vgWlkdsW3BV9K2j/VB/hOtkAp1AMIntvA2kyctd/5nkfezvtrVzoHh0zpM5e1FJPd0gL4rq03taWa8wevLz+hBd0DNfunzJXd3lXzu4szeFAycxiln2xgsx587SUCmuljSiw4ZpMxVQ0oEtoQjMtEu+k=
Received: from PAZP264CA0095.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:1fb::19)
 by MMZPR08MB788820.eurprd08.prod.outlook.com (2603:10a6:190:52::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 02:14:36 +0000
Received: from MI3PEPF00008552.eurprd05.prod.outlook.com
 (2603:10a6:102:1fb:cafe::3e) by PAZP264CA0095.outlook.office365.com
 (2603:10a6:102:1fb::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Sat, 5
 Dec 2026 02:14:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 MI3PEPF00008552.mail.protection.outlook.com (10.167.240.6) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Sat, 5 Dec 2026 02:14:35 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xbupyNH0LV2dGYt+2NfK51JoUkrCHPQRBt+sAzbbKwSbpSLhLRGWapNMj6j/VV5d7VMHsitsayoUP6fe0JWYma5LroyKemMvm7KpfjXegFtRyG8uT/e5TdxYYNFVjq8NF+7zFGQgmt7oaqCVHAgofHQIVykCKIxmgFW9gh+BxQt23/wgVlt3fjxbBXUCTiymmBCfwMx7MS2jfardkjsxASzQ2kATXDI/m5UkQiAWsOfqVsS3duPiE7h7KpBf/s9/6Y1uxpk4LuwVjtbG417sL4gdKXPSVfkydhlz/24TCFCI1aEs6muqg+ARu0PmkJmiVq7PfZ0FDtw7ZzgCcbmSnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6DtScXM5R9ruOtzy5jlsXXap6IR+4w7/Jg7i2djh5SI=;
 b=lVXRuy7WIKDLhVNABq3/67oLcqeunaBScUSMpTMVJJCE5A7w9ItXQnrw/TR9iNYIF/qljOzKVU7ElupJsnsbm4aPoHrXm54mn0RiwUkGNT1x0Av+qFOrecWUboLVEDdHB9HFLXvN9Y1BJwo08IyeECYWmN/LruLIEWomWjlFLkrBjbEEfzP7gfzSFCFEIAlRd3CkRLTxdzmIgfLOJ164naWhHf/HD+1yV/UwSGzv6+ZDHZ/l9UcBgIWmrdfEoue9kV3UNZ6wbEhlEtbz9Mia2VWl+LacQWbOiAIBLi/h5cDMVTSQAxJXQ8u2GhWKpzw1Zk53wQTLL55XsX4N1oZECQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6DtScXM5R9ruOtzy5jlsXXap6IR+4w7/Jg7i2djh5SI=;
 b=MdQzdY6yMQkZHuhSEC/vgWlkdsW3BV9K2j/VB/hOtkAp1AMIntvA2kyctd/5nkfezvtrVzoHh0zpM5e1FJPd0gL4rq03taWa8wevLz+hBd0DNfunzJXd3lXzu4szeFAycxiln2xgsx587SUCmuljSiw4ZpMxVQ0oEtoQjMtEu+k=
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com (2603:10a6:20b:605::22)
 by MI9PR08MB328067.eurprd08.prod.outlook.com (2603:10a6:290:d4::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 02:14:03 +0000
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155]) by AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155%6]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 02:14:03 +0000
From: Justin He <Justin.He@arm.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "kvmarm@lists.linux.dev" <kvmarm@lists.linux.dev>, "kvm@vger.kernel.org"
	<kvm@vger.kernel.org>, Oliver Upton <oupton@kernel.org>, Marc Zyngier
	<maz@kernel.org>, nd <nd@arm.com>
Subject: RE: [PATCH v2 2/2] KVM: selftests: arm64: Test KVM_PRE_FAULT_MEMORY
 before first KVM_RUN
Thread-Topic: [PATCH v2 2/2] KVM: selftests: arm64: Test KVM_PRE_FAULT_MEMORY
 before first KVM_RUN
Thread-Index: AQHdg884jMcXN/f3BkuV0XghEc3fbrdMmyiAgAEZf9A=
Date: Sat, 5 Dec 2026 02:14:02 +0000
Message-ID:
 <AS2PR08MB9786393CC22AA395179EB3B9F7492@AS2PR08MB9786.eurprd08.prod.outlook.com>
References: <20261204090914.459990-1-justin.he@arm.com>
 <20261204090914.459990-3-justin.he@arm.com>
 <sashiko-outbox-249501@kernel.org>
In-Reply-To: <sashiko-outbox-249501@kernel.org>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic:
	AS2PR08MB9786:EE_|MI9PR08MB328067:EE_|MI3PEPF00008552:EE_|MMZPR08MB788820:EE_
X-MS-Office365-Filtering-Correlation-Id: d37fcfdb-5e80-4ab3-2c9b-08df52758202
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|4143699003|11063799006|18002099003|22082099003|10067099003|261021121427099003|261102123227099003|56012099006|261028144727099003|261022075727099003|261022105027099003|261026140227099003|38070700021;
X-Microsoft-Antispam-Message-Info-Original:
 1cTNhOxmuUQIG/nOzsVc3oYzaWHfxagqR9e4TRHXbp2HRriA97Y/0Qlo9c4ROfYYlWvMOx+ushigC9se+YqtH83abO33bt3xiRGRurhiPucGOU64YvWrduVxrvlPmoXq2wYzio41VNGcGgp2xXS3eieeSA6DZ0jMnOZ69ECDldlSAa++Yocf1sDHAMOaPl6oPeFJW8VgTXMR/D8GRh8G/BB4uGulIy+yqoMD6GYH8q/3DObO9d4yzVjzZk1Zlchu7CiL0DqRxp8gkcAH+0OKC9HVgcxhF46LtYoYW4wnSZTjzowUHsMCeDP7YYwmIxLRgtiORAZy3UwLvuy8YnnQ8C+pmlo3NdOQl2PlVfk8vQSs15359fQAPKxbzA54VeVmUygMEVpH1b8NlzMvLZ3YelesQ49lh5rQMcJD0DLP97hCLRNjvuZXpMIS3BHltgYdgvxOHY66DIG7AFKJ1AvqYgNACJsiFbbcuJkMhEvAz9epAGx4XPftRglK4CmkKE48fW5qHdBibPK74VqS1BDGwd2Hz+RkGJBKnPsE1b7l2a42NjtPI6SFxebRivXN2pw4DzLwvcFz7LILIXWq9af0I0vAZSySx/W5M1E+QuDwyEUbEqhDklnlUEk7PB2K/p3Hx0tPjPDJON5OK6WpG0AEhlS9BpdMOxf1EHaj/E9Yoj435Cb3kzqN+SRSONbBqbG+xzBei6Q25RNlyR6tajHJ3Gf9t4EpIEJE1zWUsFnQG9Q=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS2PR08MB9786.eurprd08.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(4143699003)(11063799006)(18002099003)(22082099003)(10067099003)(261021121427099003)(261102123227099003)(56012099006)(261028144727099003)(261022075727099003)(261022105027099003)(261026140227099003)(38070700021);DIR:OUT;SFP:1101;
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
 d5aEiegVp7sQ2ZOtjrWUhzXtR36lUWTsYMY/xCcfbrIgFTH3Xlj+gVYzekr9ojuRdJ73ttEz5NT8xHj49aJ6fW7jjK+lh0+7mBesiWSUrSoyXX9fahOJVSE5vHexjszpm5zMppXaaxnG1PAzqWkW9ZGEsim1/+WM1x5shMuy7WX6xxCAvss+vlmc+LqIyeOmiwoF9IL2RG5NunkSYGW7lmnBXwckLoFLwNUz/NKq5mjz64nCMNi3o/48RItb0bF/FJ/Q+LspAvVLoEkWmUmw+1yWPuVOBD2kc2iqLmAYskM9ofB5TEaKFOCLsbGJPrXcSIUcc+Wa6yBu5S4shaX+Jw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI9PR08MB328067
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 MI3PEPF00008552.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	1a91d1d2-2b10-4f56-8af8-08df52756ea2
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|14060799003|82310400026|35042699022|36860700016|23010399003|11063799006|4143699003|18002099003|22082099003|56012099006|10067099003|261022105027099003|261022075727099003|261028144727099003|261026140227099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	KFCbYFJq1Lew3dz+hQP/t9YRDxExkG9GEkdOL7d0glx0G/umQIyq/nDOgaY18TBCFJBAEIwQcSD6a0gB0k8PgnWZjaitMbrKiKVxOokWPvsP0HgZ0DtjsuAE48sLjQa5daakMPcrYC1Y3eY+0QXAw2vuxOdFRNTDuDwhrmpe/ivCnKjcaIhPSjyy8qd4oQGqSPxncYOULnO3DXA46b7vXQel1IENpSFlpSKaMBClfEOUtiS7rX2UmkoGPy9DKkJNOl9KUEzJ3z8544CPtZFG2dXB1bYoyQ+3tXEc4vbOM/SRjbfPsPRCWfP3JKaXT78+M6tN8FYcth3EdBxhJmDZYpnN8yn8c/as4r4Swau15huJDmzE0vpTQC/lve+RqZU391/5UmlJeUssHuCY4VgTsBx9c/kBOpB/98DL1eyTHyRMinT3Lvb103RhRUAPo76nNJAgyrxc1wJ7rw/MrE2pM9ivoyYqvfu3I0a0DLRvXdFovFaDnQPTKx+476LIZ1RI0PyguyIO9+3H5yW45aCbd6V/CnGKuLSxV8Djzo9Gv2AN4EdAV+w4mzuU63cEjp1fZFwkEmTzsmWvgTJiiQbLPwYvW88kSYyiGNCkzapdoDCb9eLXprB522cGZtpEDLDJ7Q3ZzwgcFHRx27Pvbyyw843HuzsS5zQnFI8IW2v3oRn7/EWfltplAPWAU/bCdOJ/8A+zVAsPsrQyKLM/dfMWDA==
X-Forefront-Antispam-Report:
	CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(1800799024)(14060799003)(82310400026)(35042699022)(36860700016)(23010399003)(11063799006)(4143699003)(18002099003)(22082099003)(56012099006)(10067099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026140227099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	HQKzusENO2nuf6Kvu4lusVcwj1CG1nAdiAd9W13gG0nxTNqYh8Hd5v/QWcVSBzh6Ekqw6aOVx0ulMvUynSgnalJ09MfHsmbg3KDNviP1MY2N0ZIWszc5FLdkFIvi8UbH6NWHgMCywKP/Cw7V2I6SueOBg5dmdGU1tIDSVyl4E1QHC4v42PjHL+9d1OwvtLYDNjpK+OtYCF5Hr47DL8PtTylR777r6TGh2BkH2FFAGlnABdORNFwLCCJDY45hc3URvD972RpAWN3xwRAjVPaU6HRfRb7TAQlCB3EaNfq2SfPAArDw0kabW+MmnH9XhfGw8xHEOS2S/ApCCrmRVp2DSN9pHexyCiHC7nG80RpzjeoBcwYhfwxoSIrZCIVtcgYPVZGYF/egG8NQJUwJLwfUR2Yo0aR0OkEBP2/h6s8NPe6+0PYpoPPxPVLzIjxJ5Yjw
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 02:14:35.4003
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d37fcfdb-5e80-4ab3-2c9b-08df52758202
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF00008552.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MMZPR08MB788820

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogc2FzaGlrby1ib3RAa2Vy
bmVsLm9yZyA8c2FzaGlrby1ib3RAa2VybmVsLm9yZz4NCj4gU2VudDogRnJpZGF5LCBEZWNlbWJl
ciA0LCAyMDI2IDU6MjUgUE0NCj4gVG86IEp1c3RpbiBIZSA8SnVzdGluLkhlQGFybS5jb20+DQo+
IENjOiBrdm1hcm1AbGlzdHMubGludXguZGV2OyBrdm1Admdlci5rZXJuZWwub3JnOyBPbGl2ZXIg
VXB0b24NCj4gPG91cHRvbkBrZXJuZWwub3JnPjsgTWFyYyBaeW5naWVyIDxtYXpAa2VybmVsLm9y
Zz4NCj4gU3ViamVjdDogUmU6IFtQQVRDSCB2MiAyLzJdIEtWTTogc2VsZnRlc3RzOiBhcm02NDog
VGVzdA0KPiBLVk1fUFJFX0ZBVUxUX01FTU9SWSBiZWZvcmUgZmlyc3QgS1ZNX1JVTg0KPiANCj4g
VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwNCj4gaXNzdWUgdG8gY29uc2lkZXI6DQo+IC0gW01lZGl1bV0gS1ZNOiBzZWxm
dGVzdHM6IHRlc3RfcHJlX2ZpcnN0X3J1bl9lbDEoKSB1c2VzIGd1ZXN0IHBhZ2Ugc2l6ZQ0KPiAg
IGZvciBwcmUtZmF1bHQNCg0KSSByZXByb2R1Y2VkIHRoZSAtRUlOVkFMIGZhaWx1cmUgb24gYSA2
NCBLaUIgaG9zdCBrZXJuZWwNCndpdGggdjIsIGFuZCBjb25maXJtZWQgdGhhdCBzd2l0Y2hpbmcg
dGVzdF9wcmVfZmlyc3RfcnVuX2VsMSgpIHRvIHVzZQ0KZ2V0cGFnZXNpemUoKSBwYXNzZXMgb24g
Ym90aCA0IEtpQiBhbmQgNjQgS2lCIGhvc3Qga2VybmVscy4gSSdsbA0KaW5jbHVkZSB0aGlzIGZp
eCBpbiB2My4NCg0KX19fwqANCkJlc3QgUmVnYXJkcywNCkppYSBIZSAoSnVzdGluKQ0KDQo=
