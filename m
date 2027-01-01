Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.72.10
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798778207;
	b=dlCXGR2/zvpzc1zf0SXkM74jDu13j2A+SpUfx2Ye3b+oat5R27X34Oz8bNh1kiwKk6IX
	 vRXiccAutEQwcyUT4owh3kpCOryGeNzaYZcwjHPFDKhujijVvKR6LUrGdEeETq1OijwKF
	 1AUh1rgvjdoVouXpHSPG+EGhjBz5zCqMEW5vonRH/hX6gCERH8fT5I3YROKfGDpgVdHHz
	 vxjSXYtDJlJgHNaTL+Q1ljXAOrWdGnSnJKqefsQKpQ9hhN0DCD8x+8cTWA7bRvEiPKP6g
	 OaPa3GOOnJYIUONzVkdRPV4k4FuxF+7UJNje1C7aMtvnUc7cALBE939haa8qpPLbkPQ==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798778207;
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
	bh=kB+KgX/jDyWEULVGQTVwFfGm15KxdbJo1n5qksuz3Tg=;
	b=OSdCRkNBqjp2q0wK0yVhhNqrZx0l81EUBfGSZL9xuq4uyK5prqjAF+8xCsx6u9u1mnjx
	 FeVfYkNBzsUVA5lM3fNTgJpjvXXK9zMOt+cV2zNwC7C6CfxKdyEWmOClAmSBtEvW+6+1y
	 pCav22HjqMTqSlqQ1yYgvbQcJcLluDb1epoD9sbYW9RZhe1QRcnRZGhAhEOs1gppLFgFf
	 u2q6OsYJpg3wmc4H+NspMKLjydTWpo6CbglPadUHh8y9JwEnRgoN9QGueAKXSOcwnLIkv
	 MjI0uAwm1G7P49Kv/JZ2s6Tr2Otp0+D4A8aBHQPZKijzqsBOnA4pODMJqupwY2tO4Rg==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=RpImSVfo;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=RpImSVfo;
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.72.10
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013010.outbound.protection.outlook.com [52.101.72.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F050E606A683
	for <kvmarm@lists.linux.dev>; Fri,  1 Jan 2027 04:36:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F050E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=RpImSVfo;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=RpImSVfo
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=HqrAtQSo26tNfeMSXyfSYE46BvN4KIElPz8EdMGPQuD5weIil0FJ/UIm97dUCNhYRMhKgKLoQPJtbuaKLLNUBNUubTkyDkFiD/DNv18YeDiQFf5MnwLmSByAMGE5TuRLtRQ+GbRSJ+ajYCK6L6VRbCB8zPORGIs3THkI2lssOm/pjazHgFOzgWgmxHh93gMHpQ+8dVBoAeHnBkXxM8etpVdrCGYbungPclG1IgVZC5Kf/V8IasPKPPs+YKbp/7S7H1vppraD6g4/Nk1ZU1G33uUi8b6/vY2L9vVXzX80Y13rUiCtfs4or+kpeCwOrkahZ5kwtbzfqZCdaXLvdrYxXQ==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kB+KgX/jDyWEULVGQTVwFfGm15KxdbJo1n5qksuz3Tg=;
 b=wGWS8PQPWX0XYy96En/ZZRBtuIKLVo2NNBESlAhSvlhfIY79LHthGyxMkX86PPmiBaO0DpYU3kSeh7vYuswjyqj6oSu3E/Kud6DQSEld/gq/qAdcjXZJiUXe9I6+AHtLo75wEXkMWSqD+rSxIHfwt9P5i7hWYAHVytydaPawJaPCAWiJHeo5Ou30vpxQxmY2bK7ARPcpsqhYBpo1OHQMuQI8xyoAThs61wvxsCJ6+9HTmkuCipoqzDKnluQIejyIY9RafeyW8g+Nc3Jwmt/zbq1NyY00vWURBrET4zqH792eLIjZUKnGwiO7p3kZ5l5AriIcE8voDiXQsOS0YY5EiQ==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=kernel.org smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kB+KgX/jDyWEULVGQTVwFfGm15KxdbJo1n5qksuz3Tg=;
 b=RpImSVfoXqf2juHYWLB53X4LyjucayJmlctX/Cvg9buRrqO/HWWBcI0Gxh+Er5ZDdugZZDPW/5GNNtJBGSREepwkwCsWQMYiNSpi6+jEFszMu1YeTo62BxnA3POonO6V66ap/2YudKYAcYDYWcn0u2S/Pg9HxC6mexuUFUimAnk=
Received: from MI1PEPF00001598.ITAP293.PROD.OUTLOOK.COM (2603:10a6:298:1::629)
 by VI0PR08MB11019.eurprd08.prod.outlook.com (2603:10a6:800:255::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Fri, 1 Jan 2027
 04:36:38 +0000
Received: from MI3PEPF00008552.eurprd05.prod.outlook.com (2603:10a6:298:1::86)
 by MI1PEPF00001598.outlook.office365.com (2603:10a6:298:1::629) with
 Microsoft SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id
 15.21.779.10 via Frontend Transport; Fri, 1 Jan 2027 04:36:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 MI3PEPF00008552.mail.protection.outlook.com (10.167.240.6) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.804.2
 via Frontend Transport; Fri, 1 Jan 2027 04:36:37 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iQRuDqnjl0uQuWk0VT54mKQ1CIsF44wjFi4BB/tzWk/uF3ZLGbIEM88QmiWOsJtR+pzV2GDZ2DehS8AWFeNffN6shnhSPjJQvt6xfIX/Lny05dQcKOe33c9AS62aUTlN/OAwDMSFRJ9He26lAehnD6LiqHPQgyu5fQuUWWWJprCfbVPtGhjv6stPK7f8ZVju11c2rv1GQTkxHWadqPhjZSFddOM2utfpx0bELxufWJIKNXOB3pF+Fzs9/UR/g1Kwart72z/Qoa/S7UdpENSjP9xXX9P+MfKOWwWnLm/kRPUQYhQ58XjftJ+nQAD6HRrIsMfZTW0iZXCXlrcLrJIc9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kB+KgX/jDyWEULVGQTVwFfGm15KxdbJo1n5qksuz3Tg=;
 b=Gc3Bg4cePQ2958IPAQxtf4c15aEE/xN+xNZROLHuz7NiXWwYPWGcUxOtcJe/vvOlKSza1Su0usCqYd5s+sZIdBVHzNcJGyUX9sr78/VTDSo64DMbh7fSXs+UeHjCc4KmkHRgSJn2sSDAZTX8DCiHzU6lXtgD+kfkkKcNG42oq7psNO03jHJy9/x1Um0QhL06/nmxSXl/mL/2IOxONthvdUyjyRnZQmfejGksJ2v9uuVX4q6+P1z1qal/cIRRQeZY7nvw6aAg3uEc35GXOCswb5Ky4F6mGh4/7p5ulb95/o1kwwcct0i0m502y35mhtrewM0EQXdTjTHC4KYzOWe9fg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kB+KgX/jDyWEULVGQTVwFfGm15KxdbJo1n5qksuz3Tg=;
 b=RpImSVfoXqf2juHYWLB53X4LyjucayJmlctX/Cvg9buRrqO/HWWBcI0Gxh+Er5ZDdugZZDPW/5GNNtJBGSREepwkwCsWQMYiNSpi6+jEFszMu1YeTo62BxnA3POonO6V66ap/2YudKYAcYDYWcn0u2S/Pg9HxC6mexuUFUimAnk=
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com (2603:10a6:20b:605::22)
 by DU2PR08MB9961.eurprd08.prod.outlook.com with HTTP via P2P; Fri, 1 Jan 2027
 04:36:01 +0000
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155]) by AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155%6]) with mapi id 15.21.0779.010; Fri, 1 Jan 2027
 04:36:01 +0000
From: Justin He <Justin.He@arm.com>
To: Marc Zyngier <maz@kernel.org>
CC: Oliver Upton <oupton@kernel.org>, nd <nd@arm.com>, Wei Lin Chang
	<WeiLin.Chang@arm.com>, Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly
	<Joey.Gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, Suzuki Poulose
	<Suzuki.Poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, Catalin Marinas
	<Catalin.Marinas@arm.com>, Will Deacon <will@kernel.org>, Mark Rutland
	<Mark.Rutland@arm.com>, Paolo Bonzini <pbonzini@redhat.com>, Sean
 Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>,
	"kvmarm@lists.linux.dev" <kvmarm@lists.linux.dev>, "kvm@vger.kernel.org"
	<kvm@vger.kernel.org>, "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-kselftest@vger.kernel.org"
	<linux-kselftest@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v3 2/2] KVM: selftests: arm64: Test nested GICv3
 ELRSR/EISR/MISR emulation
Thread-Topic: [PATCH v3 2/2] KVM: selftests: arm64: Test nested GICv3
 ELRSR/EISR/MISR emulation
Thread-Index: AQHdlnCa80xQ9FlLdkaPgM0LjDf8n7d3Y5+AgADB2eA=
Date: Fri, 1 Jan 2027 04:36:00 +0000
Message-ID:
 <AS2PR08MB978695A26029700560E2658AF72EA@AS2PR08MB9786.eurprd08.prod.outlook.com>
References: <20261228020945.1175235-1-justin.he@arm.com>
	<20261228020945.1175235-3-justin.he@arm.com> <87mrplfkte.wl-maz@kernel.org>
In-Reply-To: <87mrplfkte.wl-maz@kernel.org>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic:
	AS2PR08MB9786:EE_|DU2PR08MB9961:EE_|MI3PEPF00008552:EE_|VI0PR08MB11019:EE_
client-request-id: 6df2a241-9940-40e2-8017-7f6fea667e7b
request-id: 4ffaceb9-90e7-48aa-6a88-08df67c0bcdd
X-MS-Office365-Filtering-Correlation-Id: 8b748972-6506-4ad2-5281-08df67c0d2c8
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|261223233116899003|22082099003|18002099003|38070700021|261028144727099003|10067099003|261022075727099003|261022105027099003|261021121427099003|261102123227099003|261026140227099003|261009223027099003|6133799003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info-Original:
 yF6NTCU2fyrnuwJdSPTX2UuwDewhQUOH4dOZ6LPzPzdyg1l4nYyZCcBff4BPxI6z2xEbEna1SPbbKiYW6UfRcAuDkaO7F3kpAiNdgb1oGtFgStcDGbCeZS2Sh75kH2fNRpxySEK1NCYFzwAR0lNq8mkbFupqpl21QS1YADu39QhyDCZFfmQLTY6dlFcNGmoGjBOhfwWZfBRXuTYuZee6/VrzXypJ89/lg85bidaz3mIUGO96aHMUZ6W8++vNXmidb1w7fnIzl9Fp8z+CzpkyTUO5KjpNMT714N9wL2qcTre+B1CNRso9F1hakSUc5m22lPWk1JKQw4DsBK+0mVXdKLTnpF3RnV+BJzFRjUP4bMqDphM4g4EH3eiNwcGAq/td+/cSfBN6BRGvWSCbaoGJI5ku7YBoKXL7DLojSSa0A1jjw34TBwWy97jPMtqFOlvyxVWKdq+Q8TRfRK0PmVGpAucjOT65iBkfe6Tp0Ix+lOYrwdiVVoXIYfzVSMe/10Z43j7XzIISuZbaRHXX7uFoxFftH9tAs6Kjl9ZP0kAPXgJquLTU4VtFq2NYuUCsK+0R/fuv44fcATYtaQqjZzQo+FNMWPdpBrUOFC/UO3DqduLx63IRQGt1uoHPDZ/13i/pvSUbzosBs+iPxA1uRXwV+15FSVqjPAT9Y2BbEf13L5vtlhFVH+0ASzdQII1yfMuu0wnQnBzi8vq3DPbGc8MfhXyLVAPlc2t3kO9MbEQ2nfI=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(261223233116899003)(22082099003)(18002099003)(38070700021)(261028144727099003)(10067099003)(261022075727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261026140227099003)(261009223027099003)(6133799003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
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
 mo9bJMoJSHah/U6467R7ehytfWeFApkCIUAfzUJbum0elDTgBkNqEMVHUoFyJ4Iy28gsSTjNRpLDbfPDNUKLbA9c4+2b0R+ZuKqUopW2hoWgjH+BGKG/NM5eW5XoywAUpUx7u34m9yu3y3PsVsf5l1xK4vfg9mP1CoT0y9TNiUIid8OdKU8aAy5NdRlNJ3tkeo7FjRy+8zMfqWbj3VWJTfH+4uxnWKSQ5+ik9gx3CthzAMvsPu98hMQeCyc9btQBRgXJeqrWWFl5Diict+W4EEs2PWRVbilDXgvpiE/uAEfobMJT0D+bbkyKd0LFujlttd6mK31qsvJLqAgB8a6tIg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR08MB9961
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 MI3PEPF00008552.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	4ffaceb9-90e7-48aa-6a88-08df67c0bcdd
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|14060799003|82310400026|261223233116899003|23010399003|7416014|376014|1800799024|35042699022|36860700016|11063799006|56012099006|4143699003|6133799003|18002099003|22082099003|261028144727099003|261026140227099003|261021121427099003|261009223027099003|261102123227099003|261022105027099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	0fxdB9NfzjuO7AXhNlTiM3KCe6LxAM7ehf/BjTzXAxtw6ulMIDOUBhFIt8Lf7HYP/cS/W2J2HZGjo12S9jHPZz64vJ+PSWsMGR2cuDKiPPZt9OUwZbWQ3pPCReoEd6QIbT98Y5ITQMeXrPQ3ixIjz4d4YHGitK8S6o2BgEXXpLb7oDQq0W9FSU7piKk4R3+EfYDCoWJDVccsXVNh2LG3XMFHBA+6v0+rLYBl7w9l99WGm68XpinjAM0O6tQ2Dok8uBKO8ejFWCoCyYcMPTqxncR3cfr3LkoiWBVmA5tOl9SPjjAPRIjXb+tt9rgsO9avbFeW/faX4G8sSgaaIQuf/2Q4VFvpgm1s06fWTrSmGB5a1jBEDGPFfcU6nO0UCx/NCOLVxGGy/Wl7q+WLZgbfo/DTwP1sPOczg4FXZgwat4Dft4fcFS+gjGkKCEUMx7R4F7oZ4jOq03Ainizvs/eh/vTzPg/lIOBAEbk713H+p+hd1fEcqkunWB8Nk8EMSFOGQDHN9lnuK1wTcA1H3GNfGiypvCSgXNdTaaHL5haX1OjpFfwr7awC3PM8k4QBWQ9Q8Uqc9DMbOZrFhn92bMaaRq/zsGLQcy0Hybrh7S0L7WEHG8T5fxqKuJdZXG8JZBqiG0/JeSyaBcPYoSgM5S5oMv6YtOnsDxlbEA/uUALb12JmtKee0/DXtk4oqZZkBhPypPVFU3/2ruXXhdR5NQh+nw==
X-Forefront-Antispam-Report:
	CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(14060799003)(82310400026)(261223233116899003)(23010399003)(7416014)(376014)(1800799024)(35042699022)(36860700016)(11063799006)(56012099006)(4143699003)(6133799003)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022105027099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Ex0HhxOPbrBr1hLt/H05faHwEYQco8quP/c+rs/b970dpLmXTMk4SyCzSXi2PyUOgyKF4ghRnLOinxukuXK4MWyweyCX4iYpLSrdXLLtJeplKPhshSpHrysefjhGoIo0HshBoZwHcr3b6OvwU5rE4P9UlDWQt6g2CvrS8AATO3dpmNZ8h04SyoRyOtfXm3WmntPBU81Ghr9G7l3XHM0e0ukybjqtIrrWmXwg7gw6rzDZCIxfvFOpqYbpyYZu1OpAwVm6m5d4+vMKToTFkUu2foFAIOk2UVnRuys7WR1L1HowYzzVKvTeIZOSVfXd8U7oIs6Kj1X0mLdKS3PNfadX33quAhNWnatGI8Id5vHXNvGeoOqLJ8iiZUQDmLknxomDzE4nUYuh1g/QVo4EfTcOBonI0xcpYMS9qoO/3dkJv3vQrTwIHZgh0o/m5p1Cm2gc
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Jan 2027 04:36:37.5888
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8b748972-6506-4ad2-5281-08df67c0d2c8
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF00008552.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR08MB11019

Hi Marc,

> -----Original Message-----
[...]
> > +#include "test_util.h"
> > +#include "ucall.h"
> > +#include "vgic.h"
> > +
> > +#include <asm/sysreg.h>
> > +#include <linux/bitfield.h>
> > +#include <linux/bits.h>
> > +
> > +#define MAX_LRS			16
> > +#define HCR_IE_MASK		GENMASK_ULL(7, 1)
>=20
> nit: it'd be (again) far more readable to build this mask by ORing the
> individual enable bits. Other than that:
>=20
> Acked-by: Marc Zyngier <maz@kernel.org>
>=20

Thanks for the Ack and happy new year. Here is the diff on top of v3 2/2
if you want to fold it in when applying:

diff --git a/tools/testing/selftests/kvm/arm64/vgic_v3_nested_mi.c b/tools/=
testing/selftests/kvm/arm64/vgic_v3_nested_mi.c
index 47f99cd44bbf..e6f98f4d2c1b 100644
--- a/tools/testing/selftests/kvm/arm64/vgic_v3_nested_mi.c
+++ b/tools/testing/selftests/kvm/arm64/vgic_v3_nested_mi.c
@@ -12,7 +12,13 @@
 #include <linux/bits.h>
=20
 #define MAX_LRS			16
-#define HCR_IE_MASK		GENMASK_ULL(7, 1)
+#define HCR_IE_MASK		(ICH_HCR_EL2_UIE |		\
+				 ICH_HCR_EL2_LRENPIE |		\
+				 ICH_HCR_EL2_NPIE |		\
+				 ICH_HCR_EL2_VGrp0EIE |		\
+				 ICH_HCR_EL2_VGrp0DIE |		\
+				 ICH_HCR_EL2_VGrp1EIE |		\
+				 ICH_HCR_EL2_VGrp1DIE)
 #define VMCR_GROUPS		(ICH_VMCR_EL2_VENG0 | ICH_VMCR_EL2_VENG1)
=20
 #define LOW_PINTID_BASE		MIN_SPI



___=A0
Best Regards,
Jia He (Justin)


