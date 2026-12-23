Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.72.71
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798030779;
	b=1tCQZRk2gzRgwl6KzFH6n5+K4eToFWtNZ4VsYuGNIUHOPrFKonBAPdgER7l17Ahzj1vW
	 I8cRnA1NkuTkW+9kwBkKsjJC9thY/hW8HXEnhnUFFsMLCmU+GQM88yZ2DbTOFOQqeACGy
	 c5k6zex1FL4Rpiqj8Ocv4IiSteSuvbDRcaoFMK+NAr69B+o63YVqGnfZwEqQaZM/hOek1
	 Q0B4LtmgV9iCHXPPqNAUwG9moLct9NY+s6vBTN7qShqbo0ZMzreXZ71HCjempYzOk8lg4
	 to1J7YZfuxBJlue4UdD4h/eGMnNjf+G1hzK9XvDDbKsrBqCQWMJnU3iYWQFnF18JBmA==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030779;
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
	bh=NNdm/e0Ej5qkBrTS+K6PISqjW0q+vhIGSO110rksLl8=;
	b=oLaJ55d0FrI5UcX8BX1C6kY/P/IimYSVuAxW7ubrq4JgG+ravB6z3Rm11hQ88EzMpH/n
	 00MfTKXcospXoV5UCW/wqYr72CMZtudgR6FVLCMVEjF3XB59WWYeOBQE4cAOS9s7zTeWb
	 BPK7vWuCZoZMgu4eLp+jqL6CDo5oWf3LL6e524jQhrNBjvpK6o+tgh3ldKf7aptKLxduw
	 fpOD2T9NWce6AEXZSHKdsBlBa2FakK9SUcVPJjV0uldKeXDPMQ+h9IEE5kz214P9CEtTL
	 9L2sS7jr89/1z7muezVuxULycVD9NyDdl7WyludpM5wvEnoUZIAODFPkNOIwdLZwCgw==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=TbPuzFCb;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=TbPuzFCb;
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.72.71
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013071.outbound.protection.outlook.com [52.101.72.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF4AD606A33D
	for <kvmarm@lists.linux.dev>; Wed, 23 Dec 2026 12:59:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF4AD606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=TbPuzFCb;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=TbPuzFCb
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=IOi25oqECq4qn5WuL2FeTyvWh/ze7CcLTYbwo/cC0XP2tKiUYozQj+4WO1v+quqyqJCUhfQmv0VPHYXFr46FcF9eUwYeMjMy/ziqSDgt3q9DXIQqpUL7Ro3YfI5BL1mpQuchlNZo4aOHdem8o226saFQ/PcYXGQz20eYW2YtqOe96MDKvjR4R1luWmPIPoiWY7sk6ODZQpLfpQB+nSg7s0g/vfPn70WDUeaDcE7XwUjwjdDF0+m2BNlV/nKFrdgumpruMKZzMAJrJs0Gup5RhZ/l9+2+/fZFpKfltdXp03unFNnAtHT2z6nKxu9WBY/7iHUvjEIqN15X5JNUd6VHuw==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NNdm/e0Ej5qkBrTS+K6PISqjW0q+vhIGSO110rksLl8=;
 b=zM/CEqcluKBDCbDb6f/Yfp5BTn7sRAX/HSWc5pR0VXb71sujm3IlYXhMTHWGyaorZ/l1mxTjHZW0GLAGl7JWXGeX9FrfywpSVZ6feiNtigjhkwycdVUdSFkaM5MAs8RVpyvWC690+Bt27IRiV6zYyW4nO1pQGcXHiW+/EbRbVqw/w8lKq/5pTkXpenergsgBMrAHoFh+UCTJaXcP7T1T2v8pyf5nDpFsquJFyypr/+gyji91QHlYMFSF4pMalq5uyAGSqTNXI29sXNu8sgkEPtMCGBDTgBZ+nqYNWeFnBJo9sknVgCZKMEwqIJuZwycXAPJ7Q23SgA0L8NyYC0lNgQ==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=kernel.org smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NNdm/e0Ej5qkBrTS+K6PISqjW0q+vhIGSO110rksLl8=;
 b=TbPuzFCb6NYmQSiWcnjeWed6Paxge8ou73d5WOjNBFBVQbyZVQ1KLMf0Ltm31oJjPO2yJwoYXPYmJ0l0crlSAtFxBZ8DCdNoiQmRrMfKHnH3Swi7fekIqEXxuSmAaeGhXs+UOK0rgiJjnVawYI5gg9IMHvDMkriDdBQWpaqxEaE=
Received: from AS4P191CA0041.EURP191.PROD.OUTLOOK.COM (2603:10a6:20b:657::14)
 by WA4PR08MB014180.eurprd08.prod.outlook.com (2603:10a6:1d0:37::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 12:59:33 +0000
Received: from DB1PEPF000509F7.eurprd02.prod.outlook.com
 (2603:10a6:20b:657:cafe::ae) by AS4P191CA0041.outlook.office365.com
 (2603:10a6:20b:657::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Wed,
 23 Dec 2026 12:59:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 DB1PEPF000509F7.mail.protection.outlook.com (10.167.242.153) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12
 via Frontend Transport; Wed, 23 Dec 2026 12:59:32 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nIzK2318kb0jTNYZGFfaoNkD+rBWfmctE8kCSrwNbWl6nI0vEvZItUbxYg8dMinYy9bZG7v0VeVBpHL0gN2BV3puB7UKevTBF4KU8J5YWfwSp7HX0BV9JLJRE6XITk9pHsUH5F3KyVdQtOWLDEI2VK45biC/ApKwxlgoi+wO1lxzAszG3d1WfXF5dpVEQf7/xxa+9xU7pw+lqdWMkHdUxeASTOnLoT6AYfYU7oICGrx5OqGkNHG0wiaUNr+vmSey5NeJwBMzcnvf/gazbAYwFVmxgBWFB9xRCSXa0z7DgyhiMQk3dtv00r7EGzxeFDGnfhcOc6YoashVmTcR4M6DdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NNdm/e0Ej5qkBrTS+K6PISqjW0q+vhIGSO110rksLl8=;
 b=c1ggWMnNTuIbOe8rp8tDaFIlI3+et3rdap7U1SA/xUOyyH5lSoQkFXk0eIFQC/59kxJUdgcJwnIsvGoDw/Pa8ZOMd+6VONBiLLASSA35S3zRQbkevpFUQV4yJimW+tDVubTYH7CJnNSrmeYN69IxWX+m+PgTH5iXNFhM1oWqkWoZ6PycC97V0WAd7k7OUCJXGm879ezE12E6IZv6eRTNeu7li+Dm9sL9xxzN06K4nYE7IVVdH5dAJd3LVMeeBJJ4RgjPsMJtd+fUhAl6LrIYUhkSaa3XLS3MZr6MAGVJ/Fm4pvU/8Reqn431HaOFX40t1IBtwVRBdBGM+e1bk4SXwA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NNdm/e0Ej5qkBrTS+K6PISqjW0q+vhIGSO110rksLl8=;
 b=TbPuzFCb6NYmQSiWcnjeWed6Paxge8ou73d5WOjNBFBVQbyZVQ1KLMf0Ltm31oJjPO2yJwoYXPYmJ0l0crlSAtFxBZ8DCdNoiQmRrMfKHnH3Swi7fekIqEXxuSmAaeGhXs+UOK0rgiJjnVawYI5gg9IMHvDMkriDdBQWpaqxEaE=
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com (2603:10a6:20b:605::22)
 by VI0PR08MB11044.eurprd08.prod.outlook.com with HTTP via P2P; Wed, 23 Dec
 2026 12:58:58 +0000
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155]) by AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155%6]) with mapi id 15.21.0731.009; Wed, 23 Dec 2026
 12:58:58 +0000
From: Justin He <Justin.He@arm.com>
To: Marc Zyngier <maz@kernel.org>
CC: Oliver Upton <oupton@kernel.org>, nd <nd@arm.com>, Wei Lin Chang
	<WeiLin.Chang@arm.com>, Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly
	<Joey.Gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, Suzuki Poulose
	<Suzuki.Poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, Catalin Marinas
	<Catalin.Marinas@arm.com>, Will Deacon <will@kernel.org>,
	"kvmarm@lists.linux.dev" <kvmarm@lists.linux.dev>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>
Subject: RE: [PATCH] KVM: arm64: nv: Exclude LRs with a pending EOI from
 ICH_ELRSR_EL2
Thread-Topic: [PATCH] KVM: arm64: nv: Exclude LRs with a pending EOI from
 ICH_ELRSR_EL2
Thread-Index: AQHdksgyx94xAGjiXEi0LkDWQ0nG9rdqfFmAgAASiLA=
Date: Wed, 23 Dec 2026 12:58:58 +0000
Message-ID:
 <AS2PR08MB9786D7A973D63EA42A800153F727A@AS2PR08MB9786.eurprd08.prod.outlook.com>
References: <20261223102653.63935-1-justin.he@arm.com>
 <861p7844le.wl-maz@kernel.org>
In-Reply-To: <861p7844le.wl-maz@kernel.org>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic:
	AS2PR08MB9786:EE_|VI0PR08MB11044:EE_|DB1PEPF000509F7:EE_|WA4PR08MB014180:EE_
client-request-id: a841f9f3-5786-4700-87c2-5f4e24dd86ca
request-id: 0c02de42-8946-41e8-9750-08df60f48263
X-MS-Office365-Filtering-Correlation-Id: f70336b0-c298-4801-d333-08df60f4968a
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|10070799003|18002099003|22082099003|38070700021|10067099003|261026121527099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|261022075727099003|261028144727099003|261026140227099003|261022105027099003|6133799003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info-Original:
 OsnwK7LuYZevuhUOI/rDTLBSCBlBo9VFBf5UTP1vnl/h447nJkMQ3o3HD5yHqk93b1XYvro8suCjqxVvpBZ3qHPzAO1qaW65uH4yCa8xapu3fXdfoc18L2BDSRGWctHLYMueW/6zii2sASJWXCzlfpu5fAA0lKRK7/GhJxYzSxkB7j3qHcJiEKiurptqNVE8xY4fWbw3I1BFqeaVsCBPo1pWptWVHVPDosHiJE8uVD1OXCNUGFYicxtsvNxaJ0LbIbVaCqCRZs2HaU8+OWSOu3/uJvwEJO1hHinxansGRpw633IotYW/WJ+aYDvkCf/pwG9tzb9UeH2MhPFxycCK2oKUQ2olgFduwqOdCocjVKzcwcAOe5Drwc+e7hQDbIFHqrR2QMAJyyQrKzldkqNWqihxKfIvLAaozkJiuDxpMNePH0Nggpc76ZkQbYirN/mItzVZaBObd8Gf400u/sKTlLUcyUUkLw6E0u+PfqoN9LTNMlSV7udBMRM+JAn1O8CILt/iyEZ+IhZf164QJP3SQoaiiougmF+Y2u8Kpin9i2mLWyo4oYUi+8YoISAF/xOcx2jB5kp4lu2NP+2z6dnCUR/yIp5cInTcJdIeR4iTd7e9xi8hpkJx6AJZFUPT5kbyn+5imrZQqtBVHoL/CHo6ZWBIP1TnSk0evgcSgQMcx7R4wi0QBoqTBbcy/JzcT83KKcLxX+79mySPmaHhp1s2Ay1kK16Btk2mEuZfQxwSH6Q=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(10070799003)(18002099003)(22082099003)(38070700021)(10067099003)(261026121527099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022075727099003)(261028144727099003)(261026140227099003)(261022105027099003)(6133799003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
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
 UGKPNmwnyb1rGcnZDYWRjWn640xEh3ghMEa7L20Zab/NeIDml6w/glHCYva2wmh5OppdfCiU3l4F6EI2Q7Ja28T0jK20Hq89XjHY5F2a0KarRP+HAw8DceekoKYddvl4/bx0JVKSVMZTPPIndnZKW78qw7iEXXlS+eaYveWoan+spip6D6+Hjfre5q7Ra6RK7KtlgEMif6A8NlugNcGg8uOGV5MbHhBjO/CAW8/Cv5R7/TGU4jPpPh0Dg9oK9SUwOL3/evjhirASgD9O7ID9kZXBLlprQlDMDm5f6WR8BQctE5CxQiWfAVB+ZDv7Wv+o1Hlt+eX3W28s/N/6dwPT9Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR08MB11044
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 DB1PEPF000509F7.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	0c02de42-8946-41e8-9750-08df60f48263
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|376014|7416014|35042699022|36860700016|14060799003|1800799024|56012099006|4143699003|11063799006|6133799003|18002099003|22082099003|261102123227099003|261028144727099003|261026140227099003|261009223027099003|261022075727099003|261021121427099003|261021123027099003|261022105027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	RZo7LRsSv2t4MiKhfxpHZ4DJBJjqV0s4BwHFWR3N5AeCWcrmrhhqPSmPy4eTR+s7YwQ4GzSTGYxbjuys7yKp1BJ905RmVoAQ+TdkJPmQNK/8Z69iOVFnK/w3cEjPnlHi87DPV5N43R6dsy+/UUsXXNm3T6gF4kTlXKTnsGGgRRnx6MxA3ZwVUBlHVWC7JFudOIP+N0DFhIPBqC0vVwAv2pzmYgwXqc5tjKbRMjmp//O02u4HHv7u2kv25JXx4Gj/5YEjKakzAytb55M0cWj3AnoeD3C+EEMnbgwXU80TG+/LiroaVmHvtuXjCf7jPYvUX32LQ8Joiyut1uN6WnsB/9pEbE8IH+N6V8hqjtc4zTSq8kcEt/23cvjs8Evea6AT1iDJPZ1m+42lTve7z8EsKfCuvTORiF3HMb3PP40JoWdx0hGKMAm5est8YWrnEs+AoN4mnDmeCtJjzI+ysimlwpWq6GhthgFmfbonBFoFxOdz++mmbk7PoGmwB0R8r7oC2vO2kP7vU+08XvUG8ms56dul7uR9YM0GK/Sc1HbW74e61qdp5CpNzhIw/BRg+cUHcRt9VN0vobRtdazAhIbcDjiVhCFsuEHeI64G1i0O8KlD2m976mwsPzK/I6cHRQ/voGTzrB/MAue/xBTon9523z5GupdOIbhTfTY4INyyPpZnqaYa3C5Mb7LPdScSj4v2u3pPkgi26h/3VnwHa9A4Pg==
X-Forefront-Antispam-Report:
	CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(376014)(7416014)(35042699022)(36860700016)(14060799003)(1800799024)(56012099006)(4143699003)(11063799006)(6133799003)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261026140227099003)(261009223027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261022105027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ScB9/0cZehBX9S7W+y+sAkxwhMVF3fCfTxRQHZRyabLSUJxrGHmYdw2GYG0071k+EZSRe7N0jSzuZwHrh9beqzLODkaTDyTEv2QEuqRgn9iHnsonomO81Dcj5VDVEfci3DZ9qqdP808AmHUSYsebjA9FOJ0DDT2cOL1ruUYf+yzVoh6Cifx+BD8XPZoSBwgxGlD8oQvN/yWjbKw9xXqdaW3mkCBnO7C3F6z2mWFjk9Y4bhLk7j29j3z4LM+L6xLxxjgSJme3DmyuY5ZqILJv+Lbh3LFUyA7df7HHKDsCT4FCIZgbXayNcynLcOONtUe1MnoXJ5Uvkfy/Ykzyx7P97FmZvLqwtLrgZuqLIMVrmOxrchE1kbJi0NBUDPTZ8QMhHUYJozg8WrqnlBMvUmSf22mPyYKDRulpvExhBuNMw2DJHkhwyECompVvzmwvgQwQ
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 12:59:32.2812
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f70336b0-c298-4801-d333-08df60f4968a
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509F7.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: WA4PR08MB014180

SGkgTWFyYywNCg0KPiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KWy4uLl0NCj4gDQo+IFdo
YXQgaXMgYSAic29mdHdhcmUgTFIiPyBBbiBMUiB3aXRob3V0IHRoZSBIVyBiaXQgc2V0IGRvZXNu
J3QgbWFrZSBpdA0KPiBhICJzb2Z0d2FyZSIgcmVnaXN0ZXIuIENvbnNpZGVyIHdyaXRpbmc6DQo+
IA0KPiAJS1ZNIHJlcG9ydHMgYWxsIGludmFsaWQgTFJzIGFzIGVtcHR5LCBpbmNsdWRpbmcgTFJz
IHRoYXQgaGF2ZQ0KPiAJdGhlIEVPSSBiaXQgc2V0Lg0KPiANCg0KU29ycnksICJzb2Z0d2FyZSBM
UiIgd2FzIG5vdCB0aGUgcmlnaHQgdGVybSBoZXJlLg0KDQo+ID4NCj4gPiBBcm0gSUhJIDAwNjlH
LCBzZWN0aW9ucyAxMi40LjMgYW5kIDEyLjQuNCwgZXhjbHVkZXMgdGhlc2UgTFJzIGZyb20NCj4g
DQo+IDAwNjlHIHdhcyByZWxlYXNlZCBpbiAyMDIxLCBpcyBtaXNzaW5nIGFsbCB0aGUgTk1JIGZ1
biwgYW5kIGlzIGZ1bGwgb2YNCj4gYnVncy4gMDA2OUguYyB3YXMgcmVsZWFzZWQgdGhpcyBtb250
aCwgYW5kIGhvcGVmdWxseSBoYXMgZmV3ZXIgYnVncy4NCj4gUGxlYXNlIHRyeSB0byB1c2UgY3Vy
cmVudCBkb2N1bWVudGF0aW9uLg0KDQpJJ2xsIHJld29yZCB0aGlzIGFuZCB1cGRhdGUgdGhlIHNw
ZWMgcmVmZXJlbmNlIHRvIElISSAwMDY5SC5jLg0KDQo+IA0KPiA+IHRoZSBlbXB0eSBsaXN0LiBS
ZXBvcnQgZWFjaCBpbnZhbGlkIExSIGluIGVpdGhlciBFSVNSIG9yIEVMUlNSLg0KPiA+IENvdW50
IGJvdGggc2V0cyBvZiBpbnZhbGlkIExScyB3aGVuIGNoZWNraW5nIGZvciB1bmRlcmZsb3csIHdo
aWNoDQo+ID4gZGVwZW5kcyBvbmx5IG9uIHRoZSBudW1iZXIgb2YgdmFsaWQgTFJzLg0KPiA+DQo+
ID4gRml4ZXM6IDk2YzJmMDMzMTFkZSAoIktWTTogYXJtNjQ6IG52OiBQbHVtYiBoYW5kbGluZyBv
ZiBHSUN2MyBFTDINCj4gYWNjZXNzZXMiKQ0KPiA+IENjOiBzdGFibGVAdmdlci5rZXJuZWwub3Jn
DQo+ID4gU2lnbmVkLW9mZi1ieTogSmlhIEhlIDxqdXN0aW4uaGVAYXJtLmNvbT4NCj4gPiAtLS0N
Cj4gPg0KPiA+ICBhcmNoL2FybTY0L2t2bS92Z2ljL3ZnaWMtdjMtbmVzdGVkLmMgfCA0ICsrLS0N
Cj4gPiAgMSBmaWxlIGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkNCj4g
Pg0KPiA+IGRpZmYgLS1naXQgYS9hcmNoL2FybTY0L2t2bS92Z2ljL3ZnaWMtdjMtbmVzdGVkLmMN
Cj4gYi9hcmNoL2FybTY0L2t2bS92Z2ljL3ZnaWMtdjMtbmVzdGVkLmMNCj4gPiBpbmRleCA4MmJm
YzRkNGYxMjIuLjJlMWZkYmJhZDgzYSAxMDA2NDQNCj4gPiAtLS0gYS9hcmNoL2FybTY0L2t2bS92
Z2ljL3ZnaWMtdjMtbmVzdGVkLmMNCj4gPiArKysgYi9hcmNoL2FybTY0L2t2bS92Z2ljL3ZnaWMt
djMtbmVzdGVkLmMNCj4gPiBAQCAtMTUwLDcgKzE1MCw3IEBAIHN0YXRpYyB2b2lkIHZnaWNfY29t
cHV0ZV9taV9zdGF0ZShzdHJ1Y3Qga3ZtX3ZjcHUNCj4gKnZjcHUsIHN0cnVjdCBtaV9zdGF0ZSAq
bWlfc3RhDQo+ID4NCj4gPiAgCQlpZiAobHJfdHJpZ2dlcnNfZW9pKGxyKSkNCj4gPiAgCQkJZWlz
ciB8PSBCSVQoaSk7DQo+ID4gLQkJaWYgKCEobHIgJiBJQ0hfTFJfU1RBVEUpKQ0KPiA+ICsJCWVs
c2UgaWYgKCEobHIgJiBJQ0hfTFJfU1RBVEUpKQ0KPiANCj4gVGhpcyBkb2Vzbid0IHNlZW0gZW5v
dWdoLiBJSEkwMDY5SC5jIDEyLjUuNiBjbGVhcmx5IHNheXM6DQo+IA0KPiA8cXVvdGU+DQo+IAlG
b3IgYW55IExpc3QgcmVnaXN0ZXIgPG4+LCB0aGUgY29ycmVzcG9uZGluZyBzdGF0dXMgYml0IGlz
IHNldA0KPiAJdG8gMSBpZiBJQ0hfTFI8bj5fRUwyLlN0YXRlIGlzIOKAmDAw4oCZIGFuZCBlaXRo
ZXINCj4gCUlDSF9MUjxuPl9FTDIuSFcgaXMgMSBvciBJQ0hfTFI8bj5fRUwyLkVPSSAoYml0IFs0
MV0pIGlzIDAuDQo+IA0KPiAJT3RoZXJ3aXNlIHRoZSBzdGF0dXMgYml0IHRha2VzIHRoZSB2YWx1
ZSAwLg0KPiA8L3F1b3RlPg0KPiANCj4gSGVyZSwgeW91J2QgZmxhZyBhcyAiZW1wdHkiIGFuIExS
IHRoYXQgaGFzIGJvdGggSFcgYW5kIEVPSSBzZXQgdG8gMCwNCj4gd2hpY2ggY29udHJhZGljdHMg
dGhlIHNwZWMuIFllcywgdGhpcyBpcyBhIGJpdCBvZGQsIGJ1dCB0aGF0J3Mgd2hhdCBpdA0KPiBz
YXlzLiBFZmZlY3RpdmVseSwgYW4gaW52YWxpZCBMUiBpcyBub3QgZW1wdHksIGJ1dCBhbiBlbXB0
eSBMUiBoYXMgYW4NCj4gaW52YWxpZCBzdGF0ZS4NCj4gDQoNCkkgdGhpbmsge1N0YXRlPTAwLCBI
Vz0wLCBFT0k9MH0gZG9lcyBzYXRpc2Z5ICJIVyBpcyAxIG9yIEVPSSBpcyAwIiwgc28NCml0cyBF
TFJTUiBiaXQgaXMgMS4gVGhlIG9ubHkgaW52YWxpZCBjYXNlIGV4Y2x1ZGVkIGZyb20gRUxSU1Ig
aXMNCntTdGF0ZT0wMCwgSFc9MCwgRU9JPTF9LCB3aGljaCBpcyB0aGUgRUlTUiBjYXNlLiBBbSBJ
IHVuZGVyc3RhbmRpbmcNCndlbGw/IA0KDQpUaGF0IHNhaWQsIHRyYWNraW5nIGludmxyIHNlcGFy
YXRlbHkgZm9yIE1JU1IuVSBpcyBzdGlsbCBjbGVhbmVyIHRoYW4NCnJlbHlpbmcgb24gZWxyc3Ig
fCBlaXNyLCBhbmQgbWF0Y2hlcyAxMi41LjEzIGRpcmVjdGx5Lg0KDQo+ID4gIAkJCWVscnNyIHw9
IEJJVChpKTsNCj4gPiAgCQlwZW5kIHw9IChsciAmIElDSF9MUl9TVEFURSkgPT0gSUNIX0xSX1BF
TkRJTkdfQklUOw0KPiA+ICAJfQ0KPiA+IEBAIC0xOTIsNyArMTkyLDcgQEAgdTY0IHZnaWNfdjNf
Z2V0X21pc3Ioc3RydWN0IGt2bV92Y3B1ICp2Y3B1KQ0KPiA+ICAJaWYgKF9fdmNwdV9zeXNfcmVn
KHZjcHUsIElDSF9IQ1JfRUwyKSAmIElDSF9IQ1JfRUwyX1VJRSkgew0KPiA+ICAJCWludCB1c2Vk
X2xycyA9IGt2bV92Z2ljX2dsb2JhbF9zdGF0ZS5ucl9scjsNCj4gPg0KPiA+IC0JCXVzZWRfbHJz
IC09IGh3ZWlnaHQxNihtaV9zdGF0ZS5lbHJzcik7DQo+ID4gKwkJdXNlZF9scnMgLT0gaHdlaWdo
dDE2KG1pX3N0YXRlLmVscnNyIHwgbWlfc3RhdGUuZWlzcik7DQo+IA0KPiBGcm9tIDEyLjUuMTM6
DQo+IA0KPiA8cXVvdGU+DQo+IAlUaGlzIG1haW50ZW5hbmNlIGludGVycnVwdCBpcyBhc3NlcnRl
ZCB3aGVuIElDSF9IQ1JfRUwyLlVJRT09MQ0KPiAJYW5kIHplcm8gb3Igb25lIG9mIHRoZSBMaXN0
IHJlZ2lzdGVyIGVudHJpZXMgYXJlIG1hcmtlZCBhcyBhDQo+IAl2YWxpZCBpbnRlcnJ1cHQsIHRo
YXQgaXMsIGlmIHRoZSBjb3JyZXNwb25kaW5nDQo+IAlJQ0hfTFI8bj5fRUwyLlN0YXRlIGJpdHMg
ZG8gbm90IGVxdWFsIDB4MC4NCj4gPC9xdW90ZT4NCj4gDQo+IFNvIHdoYXQgeW91IGhhdmUgaGVy
ZSBpcyBub3QgY29ycmVjdCBlaXRoZXIsIGFzIGl0IGlzIG1pc3NpbmcgdGhlIGNhc2UNCj4gZGVz
Y3JpYmVkIGFib3ZlIChMUi57U3RhdGUsSFcsRU9JfT09ezAwLDAsMH0gaXMgbmVpdGhlciBwYXJ0
IG9mIEVJU1INCj4gbm9yIEVMUlNSKS4NCj4gDQo+IFdoYXQgdGhpcyBtZWFucyBpcyB0aGF0IHdl
IG5lZWQgc2VwYXJhdGUgdHJhY2tpbmcgZm9yIExScyBjYXJyeWluZyBhbg0KPiBpbnZhbGlkIHN0
YXRlLiBJdCBhbHNvIG1lYW5zIHRoYXQgY29udHJhcnkgdG8gd2hhdCB0aGUgc3BlYyBzYXlzLA0K
PiBFTFJTUiBjYW5ub3QgYmUgdXNlZCB0byB0cmFjayAiZW1wdHkgTFJzIi4gWWVzLCBHSUN2MyBp
cyAqdGhhdCogZ29vZC4NCj4gDQo+IEkndmUgaGFja2VkIHRoZSBmb2xsb3dpbmcgKHVudGVzdGVk
KSBwYXRjaCwgd2hpY2ggSSBleHBlY3QgZG9lcyB0aGUNCj4gdHJpY2suIENhbiB5b3UgcGxlYXNl
IHRlc3QgaXQsIGFuZCByZXN1Ym1pdCB3aXRoIGEgc2VsZnRlc3QgdGhhdA0KPiBjaGVja3MgZm9y
IGFsbCB0aGUgcG9zc2libGUgY29tYmluYXRpb25zIG9mIFN0YXRlL0hXL0VPSSBhbmQgdGhlDQo+
IHZhbGlkaXR5IG9mIHRoZSBFTFJTUi9FSVNSL01JU1IgcmVnaXN0ZXJzLCBmb3IgYW55IGdpdmVu
IGNvbmZpZ3VyYXRpb24NCj4gb2YgSENSPw0KPiANCg0KU3VyZSwgSSBzaG91bGQgaGF2ZSBpbmNs
dWRlZCBhIGtzZWxmdGVzdCBpbiB2MS4gSSdsbCB0ZXN0IHRoaXMgd2l0aCB0aGUNCmAmYCBmaXgg
YW5kIHBvc3QgdjIgdG9nZXRoZXIgd2l0aCBhIHNlbGZ0ZXN0IGNvdmVyaW5nIGFsbCBTdGF0ZS9I
Vy9FT0kNCmNvbWJpbmF0aW9ucyBhbmQgSUNIX0hDUl9FTDIgY29uZmlndXJhdGlvbnMuDQoNCj4g
VGhhbmtzLA0KPiANCj4gCU0uDQo+IA0KPiBkaWZmIC0tZ2l0IGEvYXJjaC9hcm02NC9rdm0vdmdp
Yy92Z2ljLXYzLW5lc3RlZC5jDQo+IGIvYXJjaC9hcm02NC9rdm0vdmdpYy92Z2ljLXYzLW5lc3Rl
ZC5jDQo+IGluZGV4IDgyYmZjNGQ0ZjEyMmYuLmQwNjA1YjZjYzQ5MDQgMTAwNjQ0DQo+IC0tLSBh
L2FyY2gvYXJtNjQva3ZtL3ZnaWMvdmdpYy12My1uZXN0ZWQuYw0KPiArKysgYi9hcmNoL2FybTY0
L2t2bS92Z2ljL3ZnaWMtdjMtbmVzdGVkLmMNCj4gQEAgLTIyLDYgKzIyLDcgQEANCj4gIHN0cnVj
dCBtaV9zdGF0ZSB7DQo+ICAJdTE2CWVpc3I7DQo+ICAJdTE2CWVscnNyOw0KPiArCXUxNglpbnZs
cjsNCj4gIAlib29sCXBlbmQ7DQo+ICB9Ow0KPiANCj4gQEAgLTE0MCw5ICsxNDEsMTQgQEAgc3Rh
dGljIGJvb2wgbHJfdHJpZ2dlcnNfZW9pKHU2NCBscikNCj4gIAlyZXR1cm4gIShsciAmIChJQ0hf
TFJfU1RBVEUgfCBJQ0hfTFJfSFcpKSAmJiAobHIgJiBJQ0hfTFJfRU9JKTsNCj4gIH0NCj4gDQo+
ICtzdGF0aWMgYm9vbCBscl9pc19lbXB0eSh1NjQgbHIpDQo+ICt7DQo+ICsJcmV0dXJuICEobHIg
JiBJQ0hfTFJfU1RBVEUpICYmICgobHIgfCBJQ0hfTFJfSFcpIHx8ICEobHIgJg0KPiBJQ0hfTFJf
RU9JKSk7DQo+ICt9DQoNCnNob3VsZCBgbHIgfCBJQ0hfTFJfSFdgIGJlIGBsciAmIElDSF9MUl9I
V2A/DQoNCl9fX8KgDQpCZXN0IFJlZ2FyZHMsDQpKaWEgSGUgKEp1c3RpbikNCg0KDQo=
