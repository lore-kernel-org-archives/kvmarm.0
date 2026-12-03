Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.83.14
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796265188;
	b=milKlDJVvOBPwSZHmR7d6g2j3Qx0HcHn3yTQxmILcAY0yH70Syffc1D1oZbudkIWyOUi
	 8vSu97qVE5eDCrDkiX0gGrkWl1aHYd/Q7pAYD6TJdkQvitl1BQkm0pf1k2tqkYsnJ/xAm
	 9rV5O7anD6YBJ7vKmDPYcO5pJlY5CafMy2zA1Ex0a0/HBZsYOsehWP7DEpwC5be0jeIhB
	 CcPsLZwx3wwJmZTy9fC2aZ41KrJCsOxA0nERRcR2XTXqsXXruwCF9C5c5r6qganegoWGo
	 4BusQgAPhCy5WTwZE6LHDk1HjL6a6iTZgTOXDrip5Ahi8NUDt1eIFLBGu+XiXVPpFTQ==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265188;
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
	bh=KkGZRvEJNtJgZiLEKdTK/EPtCqoTM9X6nlQKTMvtazs=;
	b=1tCe4Ygz9JYPhKsvOeTh6WHRT0G3l5sqwe6AgSvqFln2Jnrp3B1yWy7c6envwe9UJR2q
	 M9fGFuwTcdYkQ/XbGqbZADINRJuIyPjuSFC9ZQLpiHqEgbHyiNTLIPoh45JfoCav/4OGQ
	 ick/vAzQ+2kkr6VTkaq6zIaG+XWhgdxIeYFpZ+7k2lTPIWsl0VIuNfLc6/rjWP/nhoYgh
	 MrrqgwkAsnTHy6+qKNjO+31FoUNJfo/5woi6qcWcGjcjaMhvatLDa6smVa/IFFxrx9lzh
	 5Il9IVY9c8m00oCo2PJAjo9WRvTWIwHMMepVdcWT/JqOjQYQxutNlMX/1nmTtEmh9Ug==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=NMy5QUmI;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=NMy5QUmI;
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.83.14
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013014.outbound.protection.outlook.com [52.101.83.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31645606A32C
	for <kvmarm@lists.linux.dev>; Thu,  3 Dec 2026 02:33:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31645606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=NMy5QUmI;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=NMy5QUmI
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=AAFrWoq0NtKSAIUeOWwS/VVc9/rBvM3bTIVMiCIIZ3R0v/b0UBSzrYN6PY+Fd/iklLglxFaR5SnMvD/hBsIi2fbLVbv2B3sl65aP6qHXwqI5hawFD9NrTkY3Bt6tdZDznN8BWwssRl3do8y+SabgBW0J9N6GA2TFHdv5my8Gjp+1wv/FHb8n3aR2Wa/40JPQ1b6MRnYd4Nrtfugklv3ppQfmSRH3TpX/21SRSl3Ft0iL2764cVAe5zsndDGRwH6WpyORTxo6fp3Qg42Gi1aqc2lWrWgc2mwb+hv8T4MsIo2ZvRL1PjPsnQUuhvZBV4U4S3/lN2NVHk4zx4q8+LWc3w==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KkGZRvEJNtJgZiLEKdTK/EPtCqoTM9X6nlQKTMvtazs=;
 b=CiM2hijrlIRgltnzqvB/QbwdwLRMBqjjJnkgeH8tVyFaMIq0e+G0/jFp5tIbT0NI+6vqVmJqdTczK80KwnHdn1lPlytwXsufj83NUnFBSrqM6+FJ2GsbcGdip9mrcEQZfmoy5zbEr+FTTdwVbBmlflyEho0pA3Ob+tnQCcX+1YCxF5DX9Wrndlo4ZGDtx89BMExyawVdHlXHk8/AwjyEnCMotJSrMnvs7d2grfsKi8dXdDhUEqmuJPsid1Gw2qPR9wNa+6oy+2UdxoCKqy71h5Ap2sUJkg/lchJtjGCq7Fk+sayEwc7JIL36LMO2QIIZvxEGI3Q/Jpu6Ckl62ZWMyQ==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=kernel.org smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KkGZRvEJNtJgZiLEKdTK/EPtCqoTM9X6nlQKTMvtazs=;
 b=NMy5QUmIbcpJUV+VVvGdcdUZKBKJSGi2rFU3N/gdAGyZ0D24zGO56xRzX85VgEaJ4vNfTvn6faBWulSzpPmYeGg1Qwz22REakLIig6F/YvAyJYnD5FUkbN47Wfomfo3lsfA7spXirV4che1Z2keID201gjP+rJZRbk7mNlLa1aA=
Received: from AM6PR08CA0030.eurprd08.prod.outlook.com (2603:10a6:20b:c0::32)
 by FRWPR08MB11635.eurprd08.prod.outlook.com (2603:10a6:d10:1b2::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 02:33:01 +0000
Received: from AM7PEPF00000052.EURPRD83.prod.outlook.com
 (2603:10a6:20b:c0:cafe::7a) by AM6PR08CA0030.outlook.office365.com
 (2603:10a6:20b:c0::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.11 via Frontend Transport; Thu, 3
 Dec 2026 02:33:01 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 AM7PEPF00000052.mail.protection.outlook.com (10.167.242.38) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.2
 via Frontend Transport; Thu, 3 Dec 2026 02:33:01 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DIesBmBbrAtwxapXW+jVJCtaqZFi0oBFph6vlTLNXW1vgPNe9yo4XvJYnJeJY4fuzCxh2KnqilRp5O3lK/GrKqDuCVYskVw1tg8Sp8EVW6Xsbo0dMMMDI6OdVGyhYC1l+BXEdTfavAwyKprW304+tVDBGh0Vb6TmhbgCPCS68CENtO2JXyHLOsLGI8KBNVks6DglhNfPY0c5x54nQvUpX0+qwu1DyMV5JUyq7F1nP4EOYAiW6AcS+05bohFqiX5p03Oh7KLw11fTAJxvvh9/k7rihEz1MgksKYHsgdAYfDEhPfy336fYq9tTt2aPOrQpHk44vxoJlYRGbE5iEUTjoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KkGZRvEJNtJgZiLEKdTK/EPtCqoTM9X6nlQKTMvtazs=;
 b=doGjqcjAyn0doX+R0f1OwErkQ7WICBNwGugOOEvcB2Q+vISVPHqFCg3W44yFGyKv15GpetRpf8QYVTH7OVGjR+WoXWQnNa4DnA5estVFKN5q43ajF6bW7f4kalKNLiNJ8qYcMMYxycAcdgg+okx/CSQI/mlKF4NYOpEH1mfFQot7UjJTe21WTsD9ivqsHKN/3GrxSsTCTQgPMIMGGlhl+S7Jf3DEC6QqHIIjrqw1BFZvkBFb8xuLzkf18WmVPlGMhwp1iIwCyJ2pufLOkd60rGbhEaMqZMRsgQzrYZvJf1RLMlAPDbEeUzzv9KAEDlNrLxq/h+FS2sFjWnezB+jFpA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KkGZRvEJNtJgZiLEKdTK/EPtCqoTM9X6nlQKTMvtazs=;
 b=NMy5QUmIbcpJUV+VVvGdcdUZKBKJSGi2rFU3N/gdAGyZ0D24zGO56xRzX85VgEaJ4vNfTvn6faBWulSzpPmYeGg1Qwz22REakLIig6F/YvAyJYnD5FUkbN47Wfomfo3lsfA7spXirV4che1Z2keID201gjP+rJZRbk7mNlLa1aA=
Received: from PAVPR08MB9795.eurprd08.prod.outlook.com (2603:10a6:102:31f::12)
 by DBBPR08MB5963.eurprd08.prod.outlook.com with HTTP via P2P; Thu, 3 Dec 2026
 02:32:24 +0000
Received: from PAVPR08MB9795.eurprd08.prod.outlook.com
 ([fe80::eb6a:cdda:3446:e445]) by PAVPR08MB9795.eurprd08.prod.outlook.com
 ([fe80::eb6a:cdda:3446:e445%7]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 02:32:23 +0000
From: Justin He <Justin.He@arm.com>
To: Marc Zyngier <maz@kernel.org>
CC: "oupton@kernel.org" <oupton@kernel.org>, "fuad.tabba@linux.dev"
	<fuad.tabba@linux.dev>, Joey Gouly <Joey.Gouly@arm.com>,
	"seiden@linux.ibm.com" <seiden@linux.ibm.com>, Suzuki Poulose
	<Suzuki.Poulose@arm.com>, "yuzenghui@huawei.com" <yuzenghui@huawei.com>,
	Catalin Marinas <Catalin.Marinas@arm.com>, "will@kernel.org"
	<will@kernel.org>, Mark Rutland <Mark.Rutland@arm.com>, "pbonzini@redhat.com"
	<pbonzini@redhat.com>, "seanjc@google.com" <seanjc@google.com>,
	"shuah@kernel.org" <shuah@kernel.org>, "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "kvmarm@lists.linux.dev"
	<kvmarm@lists.linux.dev>, "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"linux-kselftest@vger.kernel.org" <linux-kselftest@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v3 4/4] KVM: arm64: nv: Allow the L1 VNCR page in
 cacheable PFNMAP memory
Thread-Topic: [PATCH v3 4/4] KVM: arm64: nv: Allow the L1 VNCR page in
 cacheable PFNMAP memory
Thread-Index: AQHdftYDeaL6AOLYt0icg7bKk+vqX7dJ1k+AgADCsgA=
Date: Thu, 3 Dec 2026 02:32:23 +0000
Message-ID:
 <PAVPR08MB9795C05106A4324E4B27C193F74B2@PAVPR08MB9795.eurprd08.prod.outlook.com>
References: <20261128011447.3588988-1-justin.he@arm.com>
	<20261128011447.3588988-5-justin.he@arm.com> <86a4mnycqc.wl-maz@kernel.org>
In-Reply-To: <86a4mnycqc.wl-maz@kernel.org>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic:
	PAVPR08MB9795:EE_|DBBPR08MB5963:EE_|AM7PEPF00000052:EE_|FRWPR08MB11635:EE_
client-request-id: 73bdf59c-064e-4727-b856-fd48359a4c17
request-id: 66b67f31-cf7b-4144-0d84-08df50e5a9c6
X-MS-Office365-Filtering-Correlation-Id: ffd34f74-745b-40c1-f379-08df50e5c031
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|11063799006|4143699003|6133799003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261022075727099003|261102123227099003|261022105027099003|261028144727099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|38070700021;
X-Microsoft-Antispam-Message-Info-Original:
 5N4zhdQCCdAwdN8upFncQsvRsfzGnVF2usISAfqlYb3pgozt4bg/SJN+wl55aUulyAYcOkd4hlJVwnAivE6zQJ9Y2yQVFBeQuIRctKrlcUCo1XI4oqttjJDbpW+62ew88/mM09UEM7ItLurBXXXEYPCTT0yTGSMVuHLxgQfW97uzD2JpFsKiDD/0qDpQ3Yt60CyToJ/Lb1yYrRq50AM85QASnNDi4SpaybXpgEsrs6aDFf312x5xiEkj4pxTHjwSIk5MXQ9obbNDzK9q8GoiTosVpDps4Crn2lA2N7TEXcCIs/5wX2K1xL/sg6zbkr2xl4z4REFFJL4sIt2Ag7F7S0LJVZQc9yBQf/DfV3UAwGerlF7lbxM9x6P1fdkNLyI3aSZoQnCmZo3oAikyrJXR2Y9dk95Ejxrlp45pt+is90KvzC/3F7zVzrJCan6TA7PfwjNAmaxAtpU86+SPOUN9qDDDmkqksrm6r/LjE9SWKfhnsMyhm+ee3HmVY/IFBuDcML1H6ie5lvF2UneoJd370kWrLGFMkgPpxagU/WmtJJuE14YStKsp0hdg/MEgth4Mmvxp9lqRzr0+JNj6dDVCuqAvFw5ldMhRsR2XdWm3Q+z4gXU49JtFGrIDtu9qt8VWlhRTIW3xS2ZIp0FuBngzMcp7g+hxooHdJWz5AiurFjTOF0gjV0WI3GYPKdSdEMqnt85C1WbPdUQW27/U9ux2WFlwClDUM2CWaVDOeyB3APo=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(11063799006)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261022075727099003)(261102123227099003)(261022105027099003)(261028144727099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(38070700021);DIR:OUT;SFP:1101;
Content-Type: text/plain; charset="us-ascii"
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
 EziHZRHX4yX54PW+qlHEW5GKsgOSNk0yojLm+bd66lCVnK1XVx1++TOrDJLlo1vac2uSMvvS/tgYN7KewNRV7crpWgbbyoK4Z8ed/+xemt4sKL+VMclrK9OFsNcuotwxl6WF//CZFeA6NAlvfWM1eRkk1x64je0uzbuRGdsJ136HvyLaSEmW3GxtKSl7aMPpoPqhIgXvDGc7pheTnFWkBafKWP4VGtXRXuXXT3l1SPPhwv3MlbxsPE/rt0d8G+NkKJO7hRrKxSOMBEOIQBQ7WG1WG+2Lj3spj4zkkc4rKp5NIsqLq8CZSRG/v7h0m209rJ4HcZJMqveyebhhjJTikw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR08MB5963
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 AM7PEPF00000052.EURPRD83.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	66b67f31-cf7b-4144-0d84-08df50e5a9c6
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|1800799024|35042699022|376014|36860700016|23010399003|14060799003|82310400026|22082099003|56012099006|10067099003|261022105027099003|261021121427099003|261102123227099003|261021123027099003|261028144727099003|261026140227099003|261022075727099003|261026121527099003|261009223027099003|18002099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	aq5eT9z7Ih/o2wTCDqaXeI12FQux3drDCllkJTuSgA1SRJ74dsOcYgRT3KM/jC0QTrUvo5Ox+x+6lgCpVcdxm/wpNiEMAKjO5AOfmtC7u37cb9nb7TbReFHnep2yuH27CsbZHKjqOEhmTj4hiCaQvVUxaPUmR4nqiVMwFq37K02R7NuaPRPK6yHzGvVb7fsQNs+1QXcg/NVkqXvLNqSn4igYUI4/Z0ZyaoImBh9At5W1mPIbOZVYUaxI/edu26ruwRMVdZNbXgKXSoUpSmnCCLZGJknB8a3lNp7Ii+jE8hu1Hej5kXfWWT76zJnaZMyANfCca3vlD3H+C9ndB0II+nH/2DtEhHwa8956a4rYq7GJTmVR+Z4n3KHZgiDTRtKKfRcmf1Ja+i/U2GtOYNq5Q1dzo720EUuK6IfNneqNZlwJCGS4wZcKUGc30gJSsJ1vYgso0TsQMvlkt7P1i+SciikJ+5SIhqBEJHEb146HHyQ2NmPq2TIZho6rYfhddwV/jIXEdevuTqFBsb+EALRNcvDda322I3X67uRTOfr0MGW1LlbH4/5JO3Nk2wo9FLvHnV/SertHQc50bPih5RqM8XVm66lSBudTTdAocLj4053wkgDxUDQZRvKPVWRXoez0zZvdOsafY28pjqhYzy78/8/PDqdQqIZl2LVuyeUg5jMwc0Q2qAv8NwXSHSvxqcrCRRRIXgnrUsWk97AObeOoEw==
X-Forefront-Antispam-Report:
	CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(35042699022)(376014)(36860700016)(23010399003)(14060799003)(82310400026)(22082099003)(56012099006)(10067099003)(261022105027099003)(261021121427099003)(261102123227099003)(261021123027099003)(261028144727099003)(261026140227099003)(261022075727099003)(261026121527099003)(261009223027099003)(18002099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	9CZGSKiRZXfvRoLYyP2VXyJCI3UjOBl2HTx/UQxv8vGfXB/1pdI5meHobRFDv/hfpbeQNLNW19yVk85NNtvwBVkF0W5mf18lcqphr8t1TPUmUz/xQqSLt5KjoyF++puDT2Dmqkcx7oRN2YF2Y8hpQMygIGviDMAODGcGRZBKfG7sF23+HZf9n8A0uetQHu52iHyA5DbrA+XrNmZeYkQ6XFK1bLBNuo4HbgnCvIkrp77wQGIfV4jpQftJUf6c+GtpOFoIK0QpjYKdcsm++GLYUqY1O4bz80XYConINldtzTqjS3NRB0QS0irPfvYGze9Po0XH+reVc6ibihNOql+h0Y9e4rwLJbuqhbWW4/IDG2bk4WX/tf2339DJn81RlubCsM7LRdP6JeZLqbPmQ5F2iVpAApzMBaAi9iVEEJvkheJeSuQCnc6bnjt/0skvczdT
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 02:33:01.1079
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ffd34f74-745b-40c1-f379-08df50e5c031
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AM7PEPF00000052.EURPRD83.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FRWPR08MB11635


Hi Marc,
> -----Original Message-----
[...]
>=20
> Same as for patch #1: these two paragraphs are better kept either in
> the cover letter. Keep the commit message on point.
>=20

Agreed, I will move both test descriptions to the cover letter in v4.

> >
> > Signed-off-by: Jia He <justin.he@arm.com>
> > ---
> >  arch/arm64/include/asm/kvm_mmu.h |  2 ++
> >  arch/arm64/kvm/mmu.c             |  2 +-
> >  arch/arm64/kvm/nested.c          | 38 +++++++++++++++++++++++++++-----
> >  3 files changed, 35 insertions(+), 7 deletions(-)
> >
> > diff --git a/arch/arm64/include/asm/kvm_mmu.h
> b/arch/arm64/include/asm/kvm_mmu.h
> > index 32392abf2e21..e59c6603b137 100644
> > --- a/arch/arm64/include/asm/kvm_mmu.h
> > +++ b/arch/arm64/include/asm/kvm_mmu.h
> > @@ -385,6 +385,8 @@ static inline void kvm_fault_unlock(struct kvm *kvm=
)
> >  		read_unlock(&kvm->mmu_lock);
> >  }
> >
> > +bool kvm_vma_is_cacheable(struct vm_area_struct *vma);
> > +
> >  /*
> >   * ARM64 KVM relies on a simple conversion from physaddr to a kernel
> >   * virtual address (KVA) when it does cache maintenance as the CMO
> > diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> > index 1db10d8d6db7..cbd563ba4dd9 100644
> > --- a/arch/arm64/kvm/mmu.c
> > +++ b/arch/arm64/kvm/mmu.c
> > @@ -1639,7 +1639,7 @@ static bool kvm_vma_mte_allowed(struct
> vm_area_struct *vma)
> >  	return vma->vm_flags & VM_MTE_ALLOWED;
> >  }
> >
> > -static bool kvm_vma_is_cacheable(struct vm_area_struct *vma)
> > +bool kvm_vma_is_cacheable(struct vm_area_struct *vma)
> >  {
> >  	switch (FIELD_GET(PTE_ATTRINDX_MASK, pgprot_val(vma-
> >vm_page_prot))) {
> >  	case MT_NORMAL_NC:
> > diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
> > index 523d71d4df13..d3b77ed53ef6 100644
> > --- a/arch/arm64/kvm/nested.c
> > +++ b/arch/arm64/kvm/nested.c
> > @@ -1553,6 +1553,37 @@ static u64 read_vncr_el2(struct kvm_vcpu *vcpu)
> >  	return (u64)sign_extend64(__vcpu_sys_reg(vcpu, VNCR_EL2), 48);
> >  }
> >
> > +/*
> > + * Allow a non-memory PFN only if it comes from a cacheable VM_PFNMAP
> or
> > + * VM_MIXEDMAP VMA and the system supports cacheable PFNMAP at
> stage-2. The
> > + * VMA is looked up after the PFN has been faulted in: the caller must=
 check
> > + * mmu_invalidate_retry() against a sequence count sampled before the
> > + * fault-in.
> > + */
>=20
> This applies to normal mapping as well, doesn't it? We already have
> the non-gmem path doing VMA lookups, so this seems rather superfluous.
> Unless this is covering something else?
>=20

Yes, this adds a second VMA lookup for PFNMAP. The existing lookup
in hva_to_pfn_remapped() doesn't expose the VMA attributes to
kvm_translate_vncr(), so the patch looks up vm_page_prot again.
PFNs in the linear map bypass this lookup.

I'd prefer to keep this local to arm64 for v4 to stay aligned
with the stage-2 fault path, unless you'd rather extend the
generic fault-in interface to reuse the existing lookup.

I also reproduced a spurious SEA when replacing PFNMAP with shmem
using MAP_FIXED. In v4, both PFN fault-in errors and cacheability
failures are checked after mmu_invalidate_retry() under mmu_lock,
before SEA injection. If an invalidation is detected, KVM retries
instead.

> > +static bool vncr_pfn_is_cacheable(struct kvm_memory_slot *memslot, gfn=
_t
> gfn,
> > +				  kvm_pfn_t pfn)
> > +{
> > +	struct vm_area_struct *vma;
> > +	unsigned long hva;
> > +	bool ret =3D false;
> > +
> > +	if (pfn_is_map_memory(pfn))
> > +		return true;
> > +
> > +	if (!kvm_supports_cacheable_pfnmap())
> > +		return false;
> > +
> > +	hva =3D gfn_to_hva_memslot_prot(memslot, gfn, NULL);
> > +
> > +	mmap_read_lock(current->mm);
> > +	vma =3D vma_lookup(current->mm, hva);
> > +	if (vma && (vma->vm_flags & (VM_PFNMAP | VM_MIXEDMAP)))
> > +		ret =3D kvm_vma_is_cacheable(vma);
> > +	mmap_read_unlock(current->mm);
> > +
> > +	return ret;
> > +}
> > +
> >  static int kvm_translate_vncr(struct kvm_vcpu *vcpu, bool *is_gmem)
> >  {
> >  	struct kvm_memory_slot *memslot;
> > @@ -1625,12 +1656,7 @@ static int kvm_translate_vncr(struct kvm_vcpu
> *vcpu, bool *is_gmem)
> >  		writable =3D !(memslot->flags & KVM_MEM_READONLY);
> >  	}
> >
> > -	/*
> > -	 * FIXME: This check is too restrictive as KVM allows cacheable memor=
y
> > -	 * attributes for PFNMAP VMAs that have cacheable attributes in host
> > -	 * stage-1.
> > -	 */
> > -	if (!pfn_is_map_memory(pfn)) {
> > +	if (!vncr_pfn_is_cacheable(memslot, gfn, pfn)) {
> >  		kvm_release_faultin_page(vcpu->kvm, page, true, false);
> >  		fail_s1_walk(&vt->wr, ESR_ELx_FSC_EXTABT, false);
> >  		return -EINVAL;
>=20
> Otherwise looks OK to me.
>=20
Thanks for the review.

Best Regards,
Jia He (Justin)

