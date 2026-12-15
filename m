Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.66.61
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797327820;
	b=Hj/GlBC0PkDEXgtO0PEMf9UqRICJdPWaT4+5HF5apdk1I/0FMQ47GkpJRrtxmjUqMAaa
	 OgOvbosMIxi4XjH/ymFEaqzv4CTfGVQLIQkkOUSHtLIAAHlgIm/xpSMi2Sl57cenLVjJ0
	 8gNMd/tYwtJq6zaZho1bVbPZmv0IOD9eHKZxUBrRByPxn2wYumc6/S3SyAQ7UwVUSiTEC
	 iPv2uNFM77RENmhdfiiDekaJUtuxPPtjvU4AkmKYD0bfdPlbdniRTV7RaiGiVXVoqL7JO
	 440pC7kFJITtusgEGdq082AFsuj/N3DW2xhSOOSaGQTow++oM0jsSq+kBR8mrYFDTYg==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327820;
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
	bh=MkOBumQNPFX4rk5kCDnSMoQDUIUCeeTWggUx1Y8WX/k=;
	b=RHvznmMsqM8R+jKHOEI5f+Fx01J2kzRQR0flPpemEsumMFrcsABCZt1X59rtz2kb00o3
	 uJS12CE2GXt7+whBu5B0Bu9bsoc+ZALTyp++iTw873LvUdLer6iwSW8lQpNLKEvcanhHq
	 ZrBMNDW38QiTqD4BocN1XCLu1T5lQVpwVQJJLhTU8qiyVcfDzzQ7e/DQiIWZpnI6/ZSDU
	 3JwkyHLAjVZQFdzM3O0zIpkSAxQccsy3MqKFablVcP69zJ9LXeJ7cVuqNhVJ+pca6Fzwj
	 ZZQxkqzw1JczWVZrskijvgRQOzbdtlIbf+LUkj287jRnem2ta9962BoaVG6Gvfc4v0A==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b="W81Xm/XO";
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b="W81Xm/XO";
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.66.61
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012061.outbound.protection.outlook.com [52.101.66.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EC5B606A31D;
	Tue, 15 Dec 2026 09:43:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EC5B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=W81Xm/XO;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=W81Xm/XO
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=oEeuhbf0sd5WRhbch54aIcjkqsK04ibb1RPtya02/3SK2qyoSjbZYmjPsgKQPIS4BM0JDqhjnBNk4XCSAtWafvDKlzm1OUfVRPGbYyHMj2XjbgEVZJm+xAF+QSyz/+papyXDh8Qdazi1ejhDMO92asOP6HDBj2RVHOb10uCer5Rzn9vf4wnroVNG1/IgbcqhLcCyLBdvZ/trGK6FwTxIR2+zCRELlfywqw2ugzJf3djy3D6pIbBMGg8s/oFXThRomssHbYLLzUHbGARmtz2b7cE+Huk4vexd5eOYARItn/Zc+DOlTecQbfkUcqexj1nea9yYo5/aF9ZLPADnIb8Wqg==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MkOBumQNPFX4rk5kCDnSMoQDUIUCeeTWggUx1Y8WX/k=;
 b=OLPxajwF7t0N0oQZtewbecyG67rsfVmz9sKdnZnXZ0IqkYPo8L88CI+hlpyGnFqjp5UKXtWh/JEyXYJ3ZtyeVt6Ixy/RyFIQSV0dkkR+2xuHELQHcxPCv84LmDEOeArTdsabNNm0u+K04hOjL7AoxxGW6WvHQScmCP7YU8URoTHCgWIGR6YjC9itP71MHFFroKETJNAbaa/4rrjTq47uZdXJCSIkBePKvMKGM8ZqFvS4eqdY+n8mkF4RYkALFW1ERvQ9qy4eQgHGFLYarm/pIqJ/56SaWJFJryhcoarlsRlDqHCJLuRnNXBDa2iTfHYSF/f504GAilz6gqRIkyb0mA==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=kernel.org smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MkOBumQNPFX4rk5kCDnSMoQDUIUCeeTWggUx1Y8WX/k=;
 b=W81Xm/XOa9vQuUHQD1Yryq+kblWdYTVH0ftmkSWrR0QEA0khEQK4aLM3gZqWvVwrHAYJmqXInBSgAuiHPAECmAjee33i5zFmYKJZtWBJVAykWqr8+q9owkLBF4k59PwxXoEhfJkgdYfo2DOypUXPaBPEYR7W2YhsBFOSksxVgpY=
Received: from AS9PR05CA0019.eurprd05.prod.outlook.com (2603:10a6:20b:488::9)
 by GV2PR08MB8272.eurprd08.prod.outlook.com (2603:10a6:150:b7::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 15 Dec
 2026 09:43:26 +0000
Received: from AM1PEPF000C1ADA.eurprd02.prod.outlook.com
 (2603:10a6:20b:488:cafe::98) by AS9PR05CA0019.outlook.office365.com
 (2603:10a6:20b:488::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 09:43:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 AM1PEPF000C1ADA.mail.protection.outlook.com (10.167.242.105) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Tue, 15 Dec 2026 09:43:22 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IKA0a66P1Q5LifgOr/0xE0fKFeFzDu/B0109OU60WJY4BDYgUmOOdeEdhm21tXDu2ZTAkceB9T64gkiUS1nv3LL3L9hCiCbiysyQsoiJtit3GQ3aFhbz3WmTPj3/7dUe/9YOA4Ll56U0/hsbdVjdx52FOJGtwdH9f00qHNDdnRQj+BjoniwuuCi+NgXZwksq8vxMpH+D+EF6Bj+YjKRkZLrLPrwvwZUg6M6peuHLWXwxz9zg89g9L4Z/G/6ZYB1DN1BMLzwQpM9U8RJ5MYebuyVRAPr1L4YTE3XgJqz1V2aae2eoYGewmbeIQM58bpyUraPyxaSyENTKvzowb35VZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MkOBumQNPFX4rk5kCDnSMoQDUIUCeeTWggUx1Y8WX/k=;
 b=ffaPcX9pOUs5SjX9V+86CTYTAc1T0R/5ycmFc6D7VbOUN4JHVWFKne64aFYIli3Px4RWBVLS3li2CXU6BAUagTCqR+X38yTnY7CL7Is0ouPnqaq/NnOkSpnZLgudEUzfxeXiNP3skuPQ3Q4xPEFBcoO4ErnjKMl8Bp+F8wYHW+5ELJasbiR/jZmszChaiPlYotbdbIH9DKCbLc7+wvb2jR50sjQTYZh1L26zKUbmX9mmQcyjv2xuCq7tb6M2F5ea6JiXL5bLruaiCP+LUrMUsdSKbWTaMiPic71n3ifDEZcul0H/zCpwce//C2JRCNFVoZ+OvcxI7amVEUqs9RtTUA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MkOBumQNPFX4rk5kCDnSMoQDUIUCeeTWggUx1Y8WX/k=;
 b=W81Xm/XOa9vQuUHQD1Yryq+kblWdYTVH0ftmkSWrR0QEA0khEQK4aLM3gZqWvVwrHAYJmqXInBSgAuiHPAECmAjee33i5zFmYKJZtWBJVAykWqr8+q9owkLBF4k59PwxXoEhfJkgdYfo2DOypUXPaBPEYR7W2YhsBFOSksxVgpY=
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com (2603:10a6:20b:605::22)
 by AM7PR08MB5320.eurprd08.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 09:42:44 +0000
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155]) by AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155%6]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 09:42:44 +0000
From: Justin He <Justin.He@arm.com>
To: Marc Zyngier <maz@kernel.org>
CC: Oliver Upton <oupton@kernel.org>, nd <nd@arm.com>, Sascha Bischoff
	<Sascha.Bischoff@arm.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, Joey
 Gouly <Joey.Gouly@arm.com>, Suzuki Poulose <Suzuki.Poulose@arm.com>, Zenghui
 Yu <yuzenghui@huawei.com>, Fuad Tabba <fuad.tabba@linux.dev>, Steffen Eiden
	<seiden@linux.ibm.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "kvmarm@lists.linux.dev"
	<kvmarm@lists.linux.dev>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "linux-rt-devel@lists.linux.dev"
	<linux-rt-devel@lists.linux.dev>
Subject: RE: [PATCH v3 2/3] KVM: arm64: gic-v5: Leave WFI on an IRS reload
 request
Thread-Topic: [PATCH v3 2/3] KVM: arm64: gic-v5: Leave WFI on an IRS reload
 request
Thread-Index: AQHdiulg6R9no447EEGvJlNvLa/mx7dbGwwAgADDUqCAAQ0mAIAAstZQ
Date: Tue, 15 Dec 2026 09:42:44 +0000
Message-ID:
 <AS2PR08MB978696C532D4561440418313F75F2@AS2PR08MB9786.eurprd08.prod.outlook.com>
References: <20261213100043.741587-1-justin.he@arm.com>
	<20261213100043.741587-3-justin.he@arm.com>	<877bhdnq6n.wl-maz@kernel.org>
	<AS2PR08MB9786F4DD05C54129615C33EDF7502@AS2PR08MB9786.eurprd08.prod.outlook.com>
 <86ecbjvf73.wl-maz@kernel.org>
In-Reply-To: <86ecbjvf73.wl-maz@kernel.org>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic:
	AS2PR08MB9786:EE_|AM7PR08MB5320:EE_|AM1PEPF000C1ADA:EE_|GV2PR08MB8272:EE_
client-request-id: 6e4cca7f-b89c-41a8-b8cf-0bbc713977f6
request-id: af5453df-8982-4c6e-f602-08df5a8fc544
X-MS-Office365-Filtering-Correlation-Id: a148e441-6e47-4ec1-5106-08df5a8fdc32
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|376014|7416014|1800799024|23010399003|366016|22082099003|18002099003|38070700021|10067099003|261021121427099003|261021123027099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261102123227099003|261022075727099003|261009223027099003|6133799003|11063799006|4143699003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info-Original:
 OcMIduYoU8vF1aJ1wbb43DeBHvEWVMjd9hcmSTCkN11+Gq/zYE71fu26bFr0fcXfEU0Cc2VznxeNelkwq0NKEDMcjwNF00GZHtE4HntElFhAJPlJqQibfPY/+RUIe9HhKkFl7mkof7q9v0BRcATFe4HI9KlvPRPnGAZOJarE4oaUpJzPW7Riu4mDhSsGz2wKrDdemisocYaUVSh3hgNvdj01SFuV7kjIyYL5Zbn/PcD3QGAjSZRV3br4KX10BRHu3cI7p9TBmfH+7WI9WV2i84F9aH6K9bPrLlbAhjU2BIyvQBsm23aL18S0222dAcHJxnHBhdz0jM5HVV8300C6Zf4aCcdulF9NAQ4i1OC9vuT4LlJrLdtvcNrcrWZdOr3GXCiZoVPgkXzd81DGMabMb43UCh/1+3gPa2O9NyuR6g27COV5PVdsAmOnGWGWun8NSYLzhtmfwmWUM+Dolup68ve2IEONg6yIbMlIkl1IqLA6gDqEmD5L8K5VYrPbbVxo8H5llUvgVMGJ15asfNqakqDu3ev8V+3wKOVO0c7vspIwWRtUYq0ZTAiEcF1SNfdfx23ksuCTvui3KjG/xUZKMNnCsFTjBgR8ISyXcKIEs8GxPCfMWlhes4jeKvYkkXEWNZMEp3YLvImMRSUu3xS8gVnHgP/Vtad0bMGYdShs0bYH2ah2m1RJnLBSiqC5OXAcx0vOHE/KEHtSUDzvUNLvsy6d3savYaHQZPGYOyJoq5M=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(23010399003)(366016)(22082099003)(18002099003)(38070700021)(10067099003)(261021121427099003)(261021123027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261102123227099003)(261022075727099003)(261009223027099003)(6133799003)(11063799006)(4143699003)(56012099006)(3023799007);DIR:OUT;SFP:1101;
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
 DYZsDSH5kuwFjlPROMW2GQSckdXe0sUlybm3/MHWVu5+ZQKqDdJYzxmqeHgkvPnxVu9ko30JKDWFkJic8Nlo4cKh1l769gBtwMdNvyFpxT+5VKtsBc7P/6Nz36DqgMhyawEHva/vG24PUBp3/crWQEqnRbiehuZTbW9LXcrgjcPAGHqwD5s+sZVQWZJITJaI9ion74fG2+3JSUKwh+IdASTcFnxXqXeD5qixYMuoJWeo7SjfEgDz+oewj9Ychv1ofxSiPMTK891taPkWpr5h8Wy1jCgZuzABTMgZRd0GK3nWU4B+/2Gv7r1HJa8j9p3IiOOID/m+tri1fZTm3choNQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR08MB5320
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 AM1PEPF000C1ADA.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	af5453df-8982-4c6e-f602-08df5a8fc544
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|14060799003|35042699022|82310400026|36860700016|23010399003|1800799024|56012099006|4143699003|11063799006|261009223027099003|6133799003|3023799007|18002099003|22082099003|261028144727099003|261026121527099003|261022075727099003|261021123027099003|261026140227099003|261102123227099003|261022105027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	iM134K96Fp3dk7QUqwyOnn24j4BGAFwp323wMvgdPGZGzJUg+NnlV0Q2k2LrD9o0AG17M+hWsa/air0TTzFEFNDsmrpeB49Bj9eJhTsrwCkp8R8b+z6eEFidafSDoRu6+FqNY1Hz9w2GO3JWfZpOZ7lDsOZBfYp2CeF4+aEginqUgvJyR3/Hxttdu8DS1KMKOYcASE28qVmRgwhAjREvme5R7uPB0V90V2RZhIIOSKzcqNwDCvupCkkho7T7gKKfT+xYQQIQ7eI6zu6+s+96y0fwXdYo3hVLhr2QJS5OdNneVNsAplyzOixDSJwJW+hi15+q5HlIkG21ix0oeEyOgxNAHD6sUmYm1nQrJ55U+/kV19Qd79qmRT/68w8W8bjulZDrre4tmtJ8H7GeO5Iyy34VE6zbB7EaHxQ79d5wpDG8H5X6RKsTeXFb5PpsdaNFqaUx6ttgG6A9ETaAoh1LOg+T0s/nj3o4SJjTOruBcOhEauCvDjqFG+YT4SfywboKG1j/UHZ2Z7mnkXRCKO9wCJLXTpQs5L97UxK6vpyB8xDs2OymWGO7EbinySaivlzoYUDzSstb+T1SEEIVIAJMKf70RJL411+9XEr3x/AQ0eV1BsBBJvmB5Z2Zfpc3FaRjLkptaiP2+Wizs8ZJRVNTQXPO09C2N1/05oPPHIMjXsZOMSiWKyVP4v5xOkBUPlCFfVvAVVY0bXXZDzmYgP0WDw==
X-Forefront-Antispam-Report:
	CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(7416014)(14060799003)(35042699022)(82310400026)(36860700016)(23010399003)(1800799024)(56012099006)(4143699003)(11063799006)(261009223027099003)(6133799003)(3023799007)(18002099003)(22082099003)(261028144727099003)(261026121527099003)(261022075727099003)(261021123027099003)(261026140227099003)(261102123227099003)(261022105027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	doZlo7iCO8LBUX3hLryaMhAyYjvPx1ajjU2/VqaAb+tgmgkQgMg3cdTRIbT7Usark2dyzLB7w87gWBI1AOMsy3kp1G36FrkbWRTVoTQxWryZbkrhMc7RIfEv/qTnXFSHIsZIJms8uFKLTVXE1bLllzlEXEimCHZO8hYLvYe8wzf/Ys+4G7OhYb/7NUOPlII/H0WU3dGQoeomE1Wvahj6yu93g/Kypm23ePzeFf3KshmkVb7SMTNLEkNeGijm7+Y55GyM4i6WN9FY8T34kIG1EmWefLNA/pfwZIsH3ASSKO7KNi3MYXwFWao/fvrxLbZbSQ5Fjjg4CeksJVsrErZiCAfRdDIVblyDq57LSeCwgFuceDLNMame0w2+zy/pHE6FLbBK1X5YiVMfHPsXPteWakEts8HxtLPRkGGkYu+i8heCRxPd4JIVIlNBkZ+h+OxI
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:43:22.9970
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a148e441-6e47-4ec1-5106-08df5a8fdc32
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AM1PEPF000C1ADA.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR08MB8272



> -----Original Message-----
[...]
> > > > diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
> > > > index a148e80d0aef..6b5587330ae7 100644
> > > > --- a/arch/arm64/kvm/arm.c
> > > > +++ b/arch/arm64/kvm/arm.c
> > > > @@ -966,6 +966,10 @@ int kvm_arch_vcpu_runnable(struct kvm_vcpu
> *v)
> > > >  {
> > > >  	bool irq_lines =3D *vcpu_hcr(v) & (HCR_EL2_VI | HCR_EL2_VF |
> > > HCR_EL2_VSE);
> > > >
> > > > +	/* Leave WFI to reload the vPE after an IRS enable change. */
> > > > +	if (vcpu_get_flag(v, IN_WFI) &&
> > > kvm_test_request(KVM_REQ_RELOAD_GICv5, v))
> > > > +		return vcpu_can_run(v);
> > > > +
> > > >  	irq_lines |=3D (!irqchip_in_kernel(v->kvm) &&
> > > >  		      (kvm_timer_should_notify_user(v) ||
> > > >  		       kvm_pmu_should_notify_user(v)));
> > >
> > > Why is that specific to GICv5? GICv4 has a similar behaviour, and yet
> > > doesn't seem to require this stuff. Or does it?
> > >
> >
> > > Why is that specific to GICv5? GICv4 has a similar behaviour, and yet
> > > doesn't seem to require this stuff. Or does it?
> >
> > GICv4.1 needs this too. I reproduced it on a GICv4.1 host with
> > WFI trapping forced and halt_poll_ns=3D0. A Group 1 vSGI failed to
> > wake the target vCPU in all 10 runs.
> >
> > The target enters WFI with VGrp1En clear. Another vCPU enables
> > Group 1 and wakes the target thread. But vgic_v4_load() returns
> > early while IN_WFI is set. The thread can go back to sleep with
> > KVM_REQ_RELOAD_GICv4 still pending.
>=20
> This write-up makes no sense. VGrp1En is a host concept, which means
> that the guest doesn't know about that. Please describe the guest
> behaviour, map that onto the host expected and actual behaviours, and
> let's work out how we move from one to the other.
>=20
> But so far, you are just dumping AI gunk in your emails, and that's
> not acceptable.
>=20
> >
> > We do request a doorbell on GICv4.1. But the GIC may use the group
> > enables from the last time the vPE was scheduled (IHI 0069H.b,
> > section 8.5.2). If it does, it still sees VGrp1En clear and may
> > skip the default doorbell for the vSGI.
> >
> > On GICv5, vgic_v5_put() doesn't request a doorbell at all if the
> > IRS is disabled.
> >
> > I'll handle both reload requests in v4. I'll also fix the race on
> > v->arch.sflags that Sashiko pointed out.
>=20
> No.
>=20
> Please stop responding to sashiko, and fix the issue at hand. Please
> stop posting patches until we have come to an agreed solution. This
> trend of just sending a new series every day has to stop *now*.

Hi Marc,

Sorry for mixing up guest and host state. I'll hold off on sending
patches until we agree on the approach.

Guest scenario: vCPU 0 enables a Group 1 SGI, vCPU 1 disables Group 1
at the distributor (with nASSGIreq set), and vCPU 0 enters WFI; vCPU 1
then re-enables GICD_CTLR.EnableGrp1 and sends that SGI. vCPU 0 should
wake from WFI and acknowledge it.

On GICv4.1 (WFI trapping forced, halt_poll_ns=3D0), vCPU 0 stays asleep:

  vCPU 0                              vCPU 1
  ------                              ------
  WFI trap -> kvm_vcpu_wfi()
    set IN_WFI, vgic_v4_put(DB=3D1)
    (vPE still has VGrp1En=3D0)
    blocks in kvm_vcpu_halt()
                                      GICD_CTLR.EnableGrp1 =3D 1
                                        raises KVM_REQ_RELOAD_GICv4
                                        wakes vCPU 0 thread
  sched-in -> vgic_v4_load()
    IN_WFI set -> returns early
  kvm_arch_vcpu_runnable() =3D=3D 0
  sleeps again (reload still pending)
                                      sends Group 1 SGI to vCPU 0
                                      (no doorbell: VGrp1En still 0)
  stuck in WFI

Per IHI 0069H.b section 8.5.2, a default doorbell may check the group
enables from the last schedule, so the SGI need not ring it.

GICv5 hits the same case when the guest enters WFI with the IRS
disabled: vgic_v5_put() doesn't request a doorbell at all, and if the
vPE stays non-resident during WFI, enabling the IRS later hits the same
block loop (5/5 missed SPI wakeups on the GICv5 FVP with v2).

Below is the minimal KVM selftest for the GICv4.1 case (fails 5/5
without the fix):

  echo 0 > /sys/module/kvm/parameters/halt_poll_ns
  taskset -c 0 sh -c 'while :; do :; done' &
  taskset -c 1 sh -c 'while :; do :; done' &
  taskset -c 0,1 ./vgic_v4_wfi_sgi

--- arm64/vgic_v4_wfi_sgi.c ---
// SPDX-License-Identifier: GPL-2.0
#include <pthread.h>
#include <linux/sizes.h>
#include "kvm_util.h"
#include "delay.h"
#include "gic.h"
#include "gic_v3.h"
#include "vgic.h"
#include "ucall.h"

static volatile int stage;

static void guest_code(int cpuid)
{
	gic_init(GIC_V3, 2);

	if (cpuid =3D=3D 0) {
		u32 intid;

		local_irq_disable();
		gic_irq_enable(1);
		WRITE_ONCE(stage, 1);
		while (READ_ONCE(stage) < 2)
			cpu_relax();
		WRITE_ONCE(stage, 3);
		while ((intid =3D gic_get_and_ack_irq()) =3D=3D IAR_SPURIOUS)
			wfi();
		GUEST_ASSERT_EQ(intid, 1);
	} else {
		u32 ctlr;

		while (READ_ONCE(stage) < 1)
			cpu_relax();
		ctlr =3D readl(GICD_BASE_GVA + GICD_CTLR);
		writel((ctlr & ~GICD_CTLR_ENABLE_SS_G1) | GICD_CTLR_nASSGIreq,
		       GICD_BASE_GVA + GICD_CTLR);
		WRITE_ONCE(stage, 2);
		while (READ_ONCE(stage) < 3)
			cpu_relax();
		udelay(50000);
		writel(ctlr | GICD_CTLR_nASSGIreq | GICD_CTLR_ENABLE_SS_G1,
		       GICD_BASE_GVA + GICD_CTLR);
		udelay(10000);
		write_sysreg((1ULL << ICC_SGI1R_SGI_ID_SHIFT) | 1, icc_sgi1r_el1);
		isb();
	}
	GUEST_DONE();
}

static void *run_vcpu(void *arg)
{
	struct ucall uc;

	vcpu_run(arg);
	TEST_ASSERT_EQ(get_ucall(arg, &uc), UCALL_DONE);
	return NULL;
}

int main(void)
{
	struct kvm_vcpu *vcpus[2];
	struct kvm_vm *vm =3D vm_create_with_vcpus(2, guest_code, vcpus);
	pthread_t t0, t1;
	struct timespec ts;

	vcpu_args_set(vcpus[0], 1, 0);
	vcpu_args_set(vcpus[1], 1, 1);
	vgic_v3_setup(vm, 2, 64);

	pthread_create(&t0, NULL, run_vcpu, vcpus[0]);
	pthread_create(&t1, NULL, run_vcpu, vcpus[1]);
	pthread_join(t1, NULL);

	clock_gettime(CLOCK_REALTIME, &ts);
	ts.tv_sec +=3D 2;
	if (pthread_timedjoin_np(t0, NULL, &ts) !=3D 0)
		TEST_FAIL("vCPU 0 missed SGI wakeup in WFI");
	return 0;
}

___=A0
Best Regards,
Jia He (Justin)

