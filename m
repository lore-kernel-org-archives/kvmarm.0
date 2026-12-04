Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.70.70
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796353190;
	b=3HIJZzmhJv+UUn2ZpTFD/Y1dAPbpyES14CYcR/VUshttT/z6rwH1/0Ip4Wk7MxPKPykA
	 MLv0oJ5ZDZ/PpnVj6uEbpTH001ANjj2EW5osjtADiPUMsZEvCR9op37qNBxrqNuUPAsPV
	 fsDUWfUbvLImP2AYLEYbn/XY20n2tyP3tBxWy2GvmkWsjaUEdu8TJMiZaui3YkKmxRE+Q
	 9elB2AE5/RqjXiJf7m/bVm+MDjlk8FljTOV8IahmwTc+ouffWVHe4BWzX9OU6zZAyrxFY
	 jRYCorxpuhzhKodFBCfGCRe7VezJq/PZZ0Ta5feAGOhbTeNkWx1oCJiooPvLOOMJN+A==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796353190;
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
	bh=VHoLi+PiJw9vVuczYXQsBaxdG3ZsQ9E1GL+juSs4//Y=;
	b=nlfbwoO1WSwbg3Ixp5ke+8x/t4/aRXzZdq/zDEYjPomHaVNr9epQJeXuDBfB/c2pIU02
	 53TyFk9ILZw0C8KNDGXLXFOeIuAAnCHBLBh4eWspuBj1eKxWaANbSIcNTFbPJseDtD01p
	 DsqAwcKv9siTYE/4InOre+JAQ72WNdtuYKokF1nFd5qUSfoN3VwdQyfZNQAhPvuQPEch2
	 76PaWnebaKM/NpS48wRIYp+GkqJq2oNcrxILPNKDGzO69DEEDGZZwazCeSAKZiBhQm3lY
	 btDyS3Mg0Vf2tuul89p4TgDnPQt7tLZAGUY5Oa7ap00+M5cRD5TB72Kzjl+HenwzdIA==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=Bdi3r1Mm;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=Bdi3r1Mm;
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.70.70
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011070.outbound.protection.outlook.com [52.101.70.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEC99606A32C;
	Fri,  4 Dec 2026 02:59:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEC99606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=Bdi3r1Mm;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=Bdi3r1Mm
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=th4N/WuhELUcOgH13862ckJ498k2+K6qVAWmDg2+dT/tOyQ32LJoTXJsiBrVpAHkEobm9TUs9ArIGy0mxCdzIScuYEtDRL3ahJ2Sv+n906vmHj50NDMny308JEZdDOVAqC+LG6V9OzfHi3S1NBn1ILdbDc67Hwh+lqrYvWVAl21iz2xHz4Y7jkx9rc+VSxB5qh1i0FHb5GtIPltqonHkJshL7vr+6BLSyqKWEQ0DdozOVV3vw+jPCBCGKg94IIbzrS7dFT7KVs6FWpVKR2jFvxBF6Bz+WlnXeqDMewV4WeVjgl++kswFA3Qnpe9cFF4x6yOzXSszlbPiHTdYFmAEzA==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VHoLi+PiJw9vVuczYXQsBaxdG3ZsQ9E1GL+juSs4//Y=;
 b=E87wbQkxFn2eSH36BHTJea5wi2x6SpSInEt0G27fStOPDefF4eUdIhKshEvlsc0FpUhnXh6zKaHER0bjXjuynOCvKrDrFv/fC3zQMXZoLhbvMv7nSEGsN/ZKy4cYzzvPCRBaL3Ffq23bQernOU4BKr/N7t5MmR/TmkTWVkxaEz+sB6oV+Y9wv2P969G+4YXQiDN6xvifTsRPkkk2Xa8V777QOGNjuQH5H/8dkfxQXZXCeMyN4FFcgc4O8v5Tj0mwLhJMfHptAwQooFM9zl3VFGxCqcCq8jTekE//f8Pwaj5gDQ0pvcgqjUMrWKMRxlRoC+Lr9TYRPxtEr3pZc3l1Ng==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=arm.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=arm.com;
 dkim=pass (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VHoLi+PiJw9vVuczYXQsBaxdG3ZsQ9E1GL+juSs4//Y=;
 b=Bdi3r1Mmrzcr6TTLJj2M/D7GzkSpWCtwWCBvCnuSxo7t9qnY9V3eb8X21dwx6KzwmP6b58ri2zM83GYA5HL0A5xPtGWppmqJcjEgKk58v8lX7L3lBrNs+MfAhjThew+NTh3gUFgHW4bZ3jkqI/LlrIz9zIV3QelSuycHaNqGi0o=
Received: from PA7P264CA0171.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:36f::20)
 by AS8PR08MB8490.eurprd08.prod.outlook.com (2603:10a6:20b:567::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 02:59:42 +0000
Received: from AM7PEPF00000054.EURPRD83.prod.outlook.com
 (2603:10a6:102:36f:cafe::5) by PA7P264CA0171.outlook.office365.com
 (2603:10a6:102:36f::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 02:59:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 AM7PEPF00000054.mail.protection.outlook.com (10.167.242.40) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.0
 via Frontend Transport; Fri, 4 Dec 2026 02:59:41 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rzSxRP17oWqAHoppr/TJnV7/Uhc+ZFfX4ABXC+1HJeWv6+nCcd+Z1gEvFXaN/BKnY4VUK2HMhv7DYoM7SqKcB8Nv3HSsZHKbSd5JX4ePRoMrxNGR3Jw78YQeU6T2tc5irXvvNSljp7EC0SEiWOi5C7bpuxkWrszMlBgSN8fFonDtjOb2gys6FHC/Q+TzY9CTb4Wzk5dbBgykC5qIq4PlytlnPvGbzZYniWSaynDZdCIWqei+LHcE+wBQ7gRMbtGcY68/STLQRyCGgOWsGUMtZ81n7KIK7XGeLm+k0cJZ4NCbleniL0z9xXXH6TXNaBL2dPBgVgQ1y+tFjB5o5LpN3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VHoLi+PiJw9vVuczYXQsBaxdG3ZsQ9E1GL+juSs4//Y=;
 b=IE54pMBM2S/uczZC86Bb3l48J8Tg/LETzFVXNbrzjYw4sL2u+tkAk0Rj7a2ODtrP3e2X6OkqvFkZZRTNhkqZbzMy4NdgrV4IvA4+J3tAjEc8pZscAyZyzP0nohxD4/GtUI9dbvfPdHta2aBKuTtAFX4K0VZdMhmooSRLkdtOBufT/hT0WPhF9UCAmCOvltVhRfs9NWFnVQEV+d5bDenf7Lv9y3ovTKi+t+b1XS8J4zgXHNiZNPpylWjDjqEF9mvPuX8+kalLTJN3blzYzea32eK/zAnW+KvCyPvqT1Ouu+6PWQ9C5N4AivzR/J9GyQaAs12gz9rpLFnmKYOv4VHJrw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VHoLi+PiJw9vVuczYXQsBaxdG3ZsQ9E1GL+juSs4//Y=;
 b=Bdi3r1Mmrzcr6TTLJj2M/D7GzkSpWCtwWCBvCnuSxo7t9qnY9V3eb8X21dwx6KzwmP6b58ri2zM83GYA5HL0A5xPtGWppmqJcjEgKk58v8lX7L3lBrNs+MfAhjThew+NTh3gUFgHW4bZ3jkqI/LlrIz9zIV3QelSuycHaNqGi0o=
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com (2603:10a6:20b:605::22)
 by DBBPR08MB5961.eurprd08.prod.outlook.com (2603:10a6:10:203::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 02:59:08 +0000
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155]) by AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 02:59:07 +0000
From: Justin He <Justin.He@arm.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "kvmarm@lists.linux.dev" <kvmarm@lists.linux.dev>, "kvm@vger.kernel.org"
	<kvm@vger.kernel.org>, Oliver Upton <oupton@kernel.org>, Marc Zyngier
	<maz@kernel.org>
Subject: RE: [PATCH v4 4/4] KVM: arm64: nv: Allow the L1 VNCR page in
 cacheable PFNMAP memory
Thread-Topic: [PATCH v4 4/4] KVM: arm64: nv: Allow the L1 VNCR page in
 cacheable PFNMAP memory
Thread-Index: AQHdgxVFLMgGE7q+ukeMzFGm7RxdH7dLKU2AgADzKBA=
Date: Fri, 4 Dec 2026 02:59:07 +0000
Message-ID:
 <AS2PR08MB97869313823395285097E872F74A2@AS2PR08MB9786.eurprd08.prod.outlook.com>
References: <20261203105805.165749-1-justin.he@arm.com>
 <20261203105805.165749-5-justin.he@arm.com>
 <sashiko-outbox-247659@kernel.org>
In-Reply-To: <sashiko-outbox-247659@kernel.org>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic:
	AS2PR08MB9786:EE_|DBBPR08MB5961:EE_|AM7PEPF00000054:EE_|AS8PR08MB8490:EE_
X-MS-Office365-Filtering-Correlation-Id: e4972227-a7de-4f18-5dd3-08df51b2a49f
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|4143699003|11063799006|6133799003|261009223027099003|3023799007|18002099003|22082099003|10067099003|56012099006|261102123227099003|261021121427099003|261022105027099003|261022075727099003|261026140227099003|261026121527099003|261028144727099003|38070700021;
X-Microsoft-Antispam-Message-Info-Original:
 Vto9uYSLsloJbYAjsMAw09rZM9UWjQPrNVdYCcZ2X6PTcQK4CyKxfDePCO2NpLDdUaoDmch1Ac6C7HAmEErkRvej113cKoWf7CP7mcBNvk3g0NrtwkJHdus4yTRjaX3F8H4Rv13UmjujPMosQymcHPo1R525+STORifnxZPINnEYV86gxr9hwk46lltFeb2Z1j0aJeWkZBpRl9I7sHIX31rOVLEDZjmmwv8P+sHdUgrz/aF1hNWNqBMV9019Cw3kZubSjZQfdyCPkF4ifNGU5gBBaSBhO0S+Gf7LEIVb4WYYwov+Mibu5dFesRwNvqhJSnQO562FgJJWS1u9mWbzHXMxg+msoC1QjVWkJ3uRpnTlLg6/J5IB1wWi+qFY+6vi7F94l2CIdVQodHbkNziWR1VAJh7TOG2XnGw/r2zP6sWqEmUsi7/EdLRQX1Xm8X30tjDRDzKiDqnLz/wqla1+JLop09ENxULhMYMYyQNT9OjQo2cBouGWtigH4G1zbjyFRQCf27GOQyasiV7goXiEk1BUKviOp7SmOhOZV3ITh+taADDNnq2V2scbyox48e2+2IqfpmLWqE8jGlFGEsoiOBsbkBD2vlrZ3EGYQGdzckRm6m9l7KfenVIG3Su36TjylIL/wdoGU3R6RozyRwUpZ7Spbh0MQCuFpMdxAy8Vfvg=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS2PR08MB9786.eurprd08.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(4143699003)(11063799006)(6133799003)(261009223027099003)(3023799007)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026140227099003)(261026121527099003)(261028144727099003)(38070700021);DIR:OUT;SFP:1101;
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
 pRbHHJWgs+JJy8zGkjQBhtW0tMOniifnjxEWGspujA9uHCiU+/rcMirS0eDOPHAk9cDHofXz3rlDkmk/wzxHQuILhEPsloMYvyCUruwIDhxcbF7eJbjQacyUgganqvu4Ctwg/wgVswgNPc05fOHV/GC7MvakgPIfHDRwXW8RE8Ttmsxk/B+zsDQ14ZJbJ+rofvOZri83HdjtJ1FZVTTTAaXyS2k1B/l44P0sVOWxLCCl2VtEKO3EIrqY/NBwXJzXI7U21seeZe0//2ow9ntDt2WvnjuTKUgaGK2bgXYh3hER5AN4eA5XNypLOU54Q5I3JZ+hzXYYzXJd5k7q5hzirA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR08MB5961
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 AM7PEPF00000054.EURPRD83.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	2c83e279-7342-4a18-6662-08df51b29052
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|35042699022|376014|1800799024|36860700016|23010399003|14060799003|82310400026|10067099003|56012099006|261021121427099003|261022105027099003|261022075727099003|261009223027099003|261028144727099003|261026121527099003|261026140227099003|261102123227099003|22082099003|18002099003|11063799006|4143699003|6133799003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	BkZMjc1q5lUx951IODTuYnKVkN7c3GUoovbx736VnfgUXkBkAnWREIurXgM/ccDfdNCO+NZ153by1Zub+2MFolv1+SLW0aItcDSNx93/nxlkmEsIDA1yfHos1oVb2BrvTzspNrrs5yckttdCWUQsf8U3HdMPN7LMzQASKaxZRxLYO5CA3Hx3/WgcdQHJuukdjuXvWkNS40arXyQ/A+nwLjmtE0uqC1NbmlPW11MJBLLCO9dCkQyZCXW/ERgH7OHIML3VaKJdq37GfYCXnSeUK0oF7xqPBdXuuGFSJNQg6cbjUv6ejDz7KjOr5Hx/PBM7erE+jUJPn8QeTYoQFPxHA++nfmXIHHzz896b3gz4ZND8PX0rmpfhe4buzCDp7WQcmC+a4Q2rVeQBURF/NCmbf15WNcPWeeL8qXqjtb+nkGUempm1p5HazA7c0lpKK5mNTDNGuaIO1ABhknow3R1gg2OQnms7Uq4uIXb6pHPXXQR4gNkNy4IX79K/9g3Pq5FgigFbGPcXCaj19dyXcPvP3psOBbmb768F0r3WT9CigbfiFQcU9ukoY248AXlgxm0jOSgvO6+U+g0QGhcdPZhCQF456hwd3F3wcXbPKFmjxCq0sPc/my/lkQYrqefw4Zf/+6/AP9N78oFxQB8DvoeWFQ==
X-Forefront-Antispam-Report:
	CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(35042699022)(376014)(1800799024)(36860700016)(23010399003)(14060799003)(82310400026)(10067099003)(56012099006)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(22082099003)(18002099003)(11063799006)(4143699003)(6133799003)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	tNEi/3M0ICXsteYX1H5ln2s6Dt4jpX1B8pSAcR/hX5Xw4sqb4ozlY7SMCbIBcxhX245t6AlyKGFACQKz+ZqaiLp6XuhDr0FJ5RccSkqSoOHkF2Fhex+85Xxt7HH3xPjHFtdyxI55qTwD+KKUFGf2stTNvxyX3kfCeXBOkVoLQft9VjanFl0RDooX75LBcYI46p+jXCnFmIo+dHNGm3NBvI8OlOTuQuqwLTdI954usv7pH6NP80GVbEsz+jgD9+zp/+n6mc8/57GyFGVYH99QbaH3XS2sibCawFyMw9yMlcT1KOAXAdsxARgbixchJATSCMuaxzuHm8Jo2Qi5oB43SH+NgBgc9W6Os61k3/F12zMeeEsnffeBtkxCvhKFPcHkC9Z5gQe7kCgOfcZuzLgXwNLSGP4Rlgl1ZZYkiQP/Q4+Cnym0oDcW6rXRjOhh/4PK
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 02:59:41.6877
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e4972227-a7de-4f18-5dd3-08df51b2a49f
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AM7PEPF00000054.EURPRD83.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR08MB8490

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogc2FzaGlrby1ib3RAa2Vy
bmVsLm9yZyA8c2FzaGlrby1ib3RAa2VybmVsLm9yZz4NCj4gU2VudDogVGh1cnNkYXksIERlY2Vt
YmVyIDMsIDIwMjYgNzoxNiBQTQ0KPiBUbzogSnVzdGluIEhlIDxKdXN0aW4uSGVAYXJtLmNvbT4N
Cj4gQ2M6IGt2bWFybUBsaXN0cy5saW51eC5kZXY7IGt2bUB2Z2VyLmtlcm5lbC5vcmc7IE9saXZl
ciBVcHRvbg0KPiA8b3VwdG9uQGtlcm5lbC5vcmc+OyBNYXJjIFp5bmdpZXIgPG1hekBrZXJuZWwu
b3JnPg0KPiBTdWJqZWN0OiBSZTogW1BBVENIIHY0IDQvNF0gS1ZNOiBhcm02NDogbnY6IEFsbG93
IHRoZSBMMSBWTkNSIHBhZ2UgaW4NCj4gY2FjaGVhYmxlIFBGTk1BUCBtZW1vcnkNCj4NCj4gVGhh
bmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQgMSBw
b3RlbnRpYWwNCj4gaXNzdWUgdG8gY29uc2lkZXI6DQo+IC0gW0hpZ2hdIEtWTTogYXJtNjQ6IHZu
Y3JfcGZuX2lzX2NhY2hlYWJsZSgpIGNoZWNrcyBWTUEgcHJvdCBpbnN0ZWFkIG9mDQo+ICAgUFRF
IHByb3QNCj4gLS0NCg0KTWFrZSBzZW5zZSB0byBtZS4gSW5zcGVjdGluZyB2bWEtPnZtX3BhZ2Vf
cHJvdCBjYW4gaW5kZWVkIG1pc2NsYXNzaWZ5IGENClZNX1BGTk1BUCBtYXBwaW5nIHdob3NlIHBl
ci1QVEUgYXR0cmlidXRlcyB3ZXJlIG92ZXJyaWRkZW4gd2l0aA0Kdm1mX2luc2VydF9wZm5fcHJv
dCgpLg0KDQp2bmNyX3Bmbl9pc19jYWNoZWFibGUoKSB3aWxsIHJlc29sdmUgdGhlIGFjdHVhbCBo
b3N0IFBURSBwZ3Byb3QNCnZpYSBmb2xsb3dfcGZubWFwX3N0YXJ0KCkgYW5kIGNoZWNrIGl0IHdp
dGgga3ZtX3BncHJvdF9pc19jYWNoZWFibGUoKQ0KaW5zdGVhZCBvZiByZWx5aW5nIG9uIHZtYS0+
dm1fcGFnZV9wcm90Lg0KDQpJJ2xsIGdpdmUgaXQgYW5vdGhlciBkYXkgZm9yIGFueSBmdXJ0aGVy
IGNvbW1lbnRzIGJlZm9yZSBzZW5kaW5nIHY1Lg0KX19fDQpCZXN0IFJlZ2FyZHMsDQpKaWEgSGUg
KEp1c3RpbikNCj4NCj4gY29tbWl0IDA4ZmRmNDAxMDk3MjhmYjA3NGU5ZTQ2YjY4ZmI2NzllNTFk
YWYzYzANCj4gQXV0aG9yOiBKaWEgSGUgPGp1c3Rpbi5oZUBhcm0uY29tPg0KPg0KPiBLVk06IGFy
bTY0OiBudjogQWxsb3cgdGhlIEwxIFZOQ1IgcGFnZSBpbiBjYWNoZWFibGUgUEZOTUFQIG1lbW9y
eQ0KPg0KPiBUaGlzIGNvbW1pdCBhbGxvd3MgdGhlIEwxIFZOQ1IgcGFnZSB0byByZXNpZGUgaW4g
Y2FjaGVhYmxlIFZNX1BGTk1BUCBvcg0KPiBWTV9NSVhFRE1BUCBtZW1vcnkgb3V0c2lkZSB0aGUg
bGluZWFyIG1hcCB3aGVuIHRoZSBob3N0IHN1cHBvcnRzIEZXQg0KPiBhbmQNCj4gRElDLCBhbmQg
Y2hlY2tzIHRoZSBNTVUgaW52YWxpZGF0aW9uIHNlcXVlbmNlIGJlZm9yZSBpbmplY3RpbmcgYW4g
U0VBIG9uDQo+IGZhdWx0LWluIG9yIGNhY2hlYWJpbGl0eSBmYWlsdXJlcy4NCj4NCj4gPiBkaWZm
IC0tZ2l0IGEvYXJjaC9hcm02NC9rdm0vbmVzdGVkLmMgYi9hcmNoL2FybTY0L2t2bS9uZXN0ZWQu
Yw0KPiA+IGluZGV4IDg2N2JjZGQ2OTM4MjguLmUyOWZiMWE4YTliYTMgMTAwNjQ0DQo+ID4gLS0t
IGEvYXJjaC9hcm02NC9rdm0vbmVzdGVkLmMNCj4gPiArKysgYi9hcmNoL2FybTY0L2t2bS9uZXN0
ZWQuYw0KPiA+IEBAIC0xNTM0LDEwICsxNTM0LDM4IEBAIHN0YXRpYyB1NjQgcmVhZF92bmNyX2Vs
MihzdHJ1Y3Qga3ZtX3ZjcHUgKnZjcHUpDQo+ID4gICAgIHJldHVybiAodTY0KXNpZ25fZXh0ZW5k
NjQoX192Y3B1X3N5c19yZWcodmNwdSwgVk5DUl9FTDIpLCA0OCk7DQo+ID4gIH0NCj4gPg0KPiA+
ICsvKg0KPiA+ICsgKiBBbGxvdyBhIG5vbi1tZW1vcnkgUEZOIG9ubHkgaWYgaXQgY29tZXMgZnJv
bSBhIGNhY2hlYWJsZSBWTV9QRk5NQVANCj4gb3INCj4gPiArICogVk1fTUlYRURNQVAgVk1BIGFu
ZCB0aGUgc3lzdGVtIHN1cHBvcnRzIGNhY2hlYWJsZSBQRk5NQVAgYXQNCj4gc3RhZ2UtMi4NCj4g
PiArICovDQo+ID4gK3N0YXRpYyBib29sIHZuY3JfcGZuX2lzX2NhY2hlYWJsZShzdHJ1Y3Qga3Zt
X21lbW9yeV9zbG90ICptZW1zbG90LCBnZm5fdA0KPiBnZm4sDQo+ID4gKyAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAga3ZtX3Bmbl90IHBmbikNCj4gPiArew0KPiA+ICsgICBzdHJ1Y3Qgdm1f
YXJlYV9zdHJ1Y3QgKnZtYTsNCj4gPiArICAgdW5zaWduZWQgbG9uZyBodmE7DQo+ID4gKyAgIGJv
b2wgcmV0ID0gZmFsc2U7DQo+ID4gKw0KPiA+ICsgICBpZiAocGZuX2lzX21hcF9tZW1vcnkocGZu
KSkNCj4gPiArICAgICAgICAgICByZXR1cm4gdHJ1ZTsNCj4gPiArDQo+ID4gKyAgIGlmICgha3Zt
X3N1cHBvcnRzX2NhY2hlYWJsZV9wZm5tYXAoKSkNCj4gPiArICAgICAgICAgICByZXR1cm4gZmFs
c2U7DQo+ID4gKw0KPiA+ICsgICBodmEgPSBnZm5fdG9faHZhX21lbXNsb3RfcHJvdChtZW1zbG90
LCBnZm4sIE5VTEwpOw0KPiA+ICsNCj4gPiArICAgbW1hcF9yZWFkX2xvY2soY3VycmVudC0+bW0p
Ow0KPiA+ICsgICB2bWEgPSB2bWFfbG9va3VwKGN1cnJlbnQtPm1tLCBodmEpOw0KPiA+ICsgICBp
ZiAodm1hICYmICh2bWEtPnZtX2ZsYWdzICYgKFZNX1BGTk1BUCB8IFZNX01JWEVETUFQKSkpDQo+
ID4gKyAgICAgICAgICAgcmV0ID0ga3ZtX3ZtYV9pc19jYWNoZWFibGUodm1hKTsNCj4gPiArICAg
bW1hcF9yZWFkX3VubG9jayhjdXJyZW50LT5tbSk7DQo+ID4gKw0KPiA+ICsgICByZXR1cm4gcmV0
Ow0KPiA+ICt9DQo+DQo+IFtTZXZlcml0eTogSGlnaF0NCj4gQ2FuIGt2bV92bWFfaXNfY2FjaGVh
YmxlKCkgbWlzY2xhc3NpZnkgZGV2aWNlIE1NSU8gb3Igbm9uLWNhY2hlYWJsZSBQRk5zDQo+IGFz
IGNhY2hlYWJsZSB3aGVuIHRoZSBiYWNraW5nIGRyaXZlciB1c2VzIHZtZl9pbnNlcnRfcGZuX3By
b3QoKT8NCj4NCj4ga3ZtX3ZtYV9pc19jYWNoZWFibGUoKSBvbmx5IGluc3BlY3RzIHZtYS0+dm1f
cGFnZV9wcm90LCB3aGVyZWFzIGRyaXZlcnMNCj4gdXNpbmcgdm1mX2luc2VydF9wZm5fcHJvdCgp
IGNhbiBsZWF2ZSB2bWEtPnZtX3BhZ2VfcHJvdCBjYWNoZWFibGUgYW5kDQo+IHNldCBub24tY2Fj
aGVhYmxlIFBURSBhdHRyaWJ1dGVzIG9uIGZhdWx0LiAgRm9yIGV4YW1wbGUsDQo+IHBhbnRob3Jf
bW1pb192bV9mYXVsdCgpIG1hcHMgR1BVIE1NSU8gd2l0aCBwZ3Byb3Rfbm9uY2FjaGVkKCkuDQo+
DQo+IElmIHVzZXJzcGFjZSBiYWNrcyBhIG1lbXNsb3Qgd2l0aCBzdWNoIGEgVk1BIGFuZCBwb2lu
dHMgVk5DUl9FTDIgYXQgaXQsDQo+IGt2bV9tYXBfbDFfdm5jcigpIHdpbGwgbWFwIHRoZSBkZXZp
Y2UgTU1JTyBwYWdlIGludG8gdGhlIGhvc3QgRUwyIGZpeG1hcA0KPiB3aXRoIFBBR0VfS0VSTkVM
IG9yIFBBR0VfS0VSTkVMX1JPIGF0dHJpYnV0ZXMuICBDYWNoZWFibGUgYWNjZXNzZXMgb3INCj4g
d3JpdGViYWNrcyB0aHJvdWdoIHRoZSBmaXhtYXAgY2FuIHRoZW4gdHJpZ2dlciBhIGhvc3QgRUwy
IFNFcnJvci4NCj4NCj4gU2luY2UgZm9sbG93X3Bmbm1hcF9zdGFydCgpIGFscmVhZHkgcmVzb2x2
ZXMgdGhlIGFjdHVhbCBQVEUgcGdwcm90IGR1cmluZw0KPiBfX2t2bV9mYXVsdGluX3BmbigpLCBj
aGVja2luZyB0aGUgUFRFIGF0dHJpYnV0ZXMgaW5zdGVhZCBvZg0KPiB2bWEtPnZtX3BhZ2VfcHJv
dCB3b3VsZCBhdm9pZCB0aGlzIG1pc21hdGNoLg0KPg0KPiAtLQ0KPiBTYXNoaWtvIEFJIHJldmll
dyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMDMxMDU4MDUuMTY1NzQ5
LTEtDQo+IGp1c3Rpbi5oZUBhcm0uY29tP3BhcnQ9NA0KSU1QT1JUQU5UIE5PVElDRTogVGhlIGNv
bnRlbnRzIG9mIHRoaXMgZW1haWwgYW5kIGFueSBhdHRhY2htZW50cyBhcmUgY29uZmlkZW50aWFs
IGFuZCBtYXkgYWxzbyBiZSBwcml2aWxlZ2VkLiBJZiB5b3UgYXJlIG5vdCB0aGUgaW50ZW5kZWQg
cmVjaXBpZW50LCBwbGVhc2Ugbm90aWZ5IHRoZSBzZW5kZXIgaW1tZWRpYXRlbHkgYW5kIGRvIG5v
dCBkaXNjbG9zZSB0aGUgY29udGVudHMgdG8gYW55IG90aGVyIHBlcnNvbiwgdXNlIGl0IGZvciBh
bnkgcHVycG9zZSwgb3Igc3RvcmUgb3IgY29weSB0aGUgaW5mb3JtYXRpb24gaW4gYW55IG1lZGl1
bS4gVGhhbmsgeW91Lg0K
