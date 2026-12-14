Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797221727;
	b=DdK0Vc1NNGWGgLXomWNIfM5ZGSMbrIiRC2VrBN8hvranXh7MuMXBkjzqnhKyDTX03ZT/
	 ErYwGySR76UyvQnquG6icAQP5ApA9kPFhudqKi0bf2hkasfLRClNzOCEcsMUzBj94DO90
	 kvjbTaL9Dr653cgzgXpIImmgxnAKSPMWAwNDHhm9IvnnZQjP94eROGoQ1Rf3Q0+roBVkh
	 NSm8zy24T0Iv1rdMqaqVV4AjO9mi/Eq9GVrvk95sPNbSX2BMX0vl8VpkPGZjbhPsyhiLt
	 gimLq07AgIlMRsYFRk/YUPTUN6tN9MveXvsZDebuSqwfrY4B7h8XcvlbmLYSEAGb2/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797221727;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:nodisclaimer:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=HuB5upYilhxQsYPN0e6EB44K8olAfY0HXy830eAqvjc=;
	b=sc9DfArySk6YmxCa8v/OFPG7mVgDAkj2r7kIZCQYNy6norYVXI8UgN2GTHpNRT0nTRtX
	 5L3PSnYZdKi3AjxRanyURHunOg5oA/wecv692ac//oPpMyfyCebUi4vYvGLo6xB6Y1pt1
	 BO1MlnDPCPhUhaL/JZBcajhiPax0N0Jh9Cybl/QlJoZkrjcc2/QgMHLeQqXLuW2jW+F2h
	 8HIh9Tp2YHd6yvZtpE5gktNXqYC1y71c1VoTpxM/9lN2KbWooHo/hzTVuen/+x4pDNX0w
	 hntkOIgGsTdhNcoClSCxYaFWqQunIKWqx7FuRKAyCk87NhiqBxzd0lp+htDS5KL4XnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=ixQkWSge;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.21
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011021.outbound.protection.outlook.com [52.101.70.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31E7A606A31D;
	Mon, 14 Dec 2026 04:15:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31E7A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=ixQkWSge
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CBkzN59V1lFl9nF0ts7l+836k5wOh2ffmSOXHq82ao4O18KjFlUe2z8oWrZgf1htLLUHyAH1JJlPy+QID3dteQoWGTonYJ8SZ2YG31lqcQWgop0WKcjrMIRiFOoCcoDbZSjLi/YuK7QUkv1e+qji3xJWNuVxGEvJiGmC/nFarXqm+NnxEzcnJO6ZIfCbdBB6iZKsrkPtp1vwBzYcT3YG+YI1T//2u6+bJNXUnMEpVJAHZf91mpcw3Fpk6oc2VbDdmkZ85jnqPtlqxHXKbapLx4Maf507IkiyQZ3COiWfCme/ePT+CSzOf+xPJAMSlmakzw4psZsJcsxReJ/uIDz2FQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HuB5upYilhxQsYPN0e6EB44K8olAfY0HXy830eAqvjc=;
 b=e/1Q2k1ApaOkNv1tfcN94dPnMZJx2Ui1wNhjPrwnBvpkvttLeigvNg2l2viq+pW5sZ9ctjIMoM4k0u87mzGgyYG+P+jNWzB5j/GRlIB65PgvkE7BRBoEHBYRyyMFQZ/KiFbEisFy9j3FATfDF+Ya88ieNmE9a8hUKRRim5onpHAxocmMWDAIsWiOUp6ENStLcza40acuur34TYqY/01bhUV+omInNjsSk8H6woGeVXiiHHEGhN3/LKNi59BLt1H0jN20RNImcYPy+FabLSM7nhIz7CGs92r2PXfDsB2tEUt95xec40GA8g6RHRyECdQP8YfT6roLR9hpgWZx/kPQ3Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HuB5upYilhxQsYPN0e6EB44K8olAfY0HXy830eAqvjc=;
 b=ixQkWSge8HtqwEPLhqqLmgZT6h39NWHHao9CAoUIYJXyFEvaR9koZ46C8ab3H8erLtjG15M1assD17LhDYVzdiHHn/gu2JDOwllLCshpd8qlPXjc6jKzELy33YHS0mwl71p5HLXGwTNpc18eG7RhTtrwkywmfMuNdaahDErWlK4=
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com (2603:10a6:20b:605::22)
 by DU5PR08MB10679.eurprd08.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 04:15:23 +0000
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155]) by AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155%6]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 04:15:23 +0000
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
Thread-Index: AQHdiulg6R9no447EEGvJlNvLa/mx7dbGwwAgADDUqA=
Date: Mon, 14 Dec 2026 04:15:23 +0000
Message-ID:
 <AS2PR08MB9786F4DD05C54129615C33EDF7502@AS2PR08MB9786.eurprd08.prod.outlook.com>
References: <20261213100043.741587-1-justin.he@arm.com>
	<20261213100043.741587-3-justin.he@arm.com> <877bhdnq6n.wl-maz@kernel.org>
In-Reply-To: <877bhdnq6n.wl-maz@kernel.org>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic: AS2PR08MB9786:EE_|DU5PR08MB10679:EE_
x-ms-publictraffictype: Email
client-request-id: 0a6fba09-9295-4e97-8d45-c0f50fdb5218
request-id: 03c2599b-53ca-4e92-0c91-08df5998dfe8
x-ms-office365-filtering-correlation-id: 03c2599b-53ca-4e92-0c91-08df5998dfe8
nodisclaimer: true
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|10070799003|22082099003|18002099003|38070700021|10067099003|261028144727099003|261102123227099003|261026121527099003|261026140227099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|11063799006|56012099006|4143699003;
x-microsoft-antispam-message-info:
 asWEf+1FhDOzVnOhP3hsbSmF5OPxePh1wk1ogV9qU1ijGSJR0rel8I8wJyav7+FD/ZVN//MZLwSaBRPxD4xoT2J46OvdEy/ByC/Qaox/MiLlFwsRC+F1ryaVqmsdUQ3UPcSwPi+2AEjYfQe+hQaZDgfEC+UuIU9jmtU5c+ZLZlbsons/OBRGyk8O+15BhVqbI98kiIlLiYw5EIxdLaZubCKlVZqSFwTe+J9+27r9yOMG5zOsd/N58p3rGWpctF0kgd5G1dKnq0bdzScytMX6bRM62hI4xqS7CJDhalbmieI2X7R525KJxRTnZIeJQb5XOm1XjAEWg3gkaRJMtYR1vyMvj2vqJZlMvEGeusw/ggHLbyQXZyIBpG07lLSH0EIlg5QOl9rL7bEUGbJopRx1QuBnjy244U0B59QCx/nia1hyjHKynq8H0h3NrrM4WFsKZhKV9n0s5lBD5sU5OORcGvFU/whrgePGWty0jdXTlsMS61y4b9Wlr2Twww5YrBoLF3sp3vwMl5SstmOuNURFZXElw3K9pI8yGFk5jWomnmBLBQ3vvOlThtQGEiiqflN+onzhmhKszrALcvXMojWjH/El+MTJKpvKcVsXUTf75LrxBCFelN4rHrvuICE6n7hfqlrHUatqovtrRCnlH6RwXLfVzRWnIWkoErpiEoLJ5DM0XOLTVb5OOEaJzbYWLSci6vH6UPWKakFwDmMxiC+4nUhgl6Um+6cmr12p76ZZVrc=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(10070799003)(22082099003)(18002099003)(38070700021)(10067099003)(261028144727099003)(261102123227099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?X4wxdZ+ms+oxLxmrqNdIkcjI5N3wXELH6SATFtV9vcYJEzE7E2K5VMpTUh?=
 =?iso-8859-1?Q?SEhkMj/nL0HPoGUsHjzUQRGwv9AebypJSvKetnRBDxh9awpFIT9CrEPNnK?=
 =?iso-8859-1?Q?gAo9JEsW6pCigBX/oH1tptBxsOBZnrFBUQYlo0ZvZMTqQjHHEmkTXWl2UL?=
 =?iso-8859-1?Q?6J5LR+T16W11f9w4uikt6Xq3AN5RdsLpZvsB42YPMN1ExUW5QkC5T0aCV9?=
 =?iso-8859-1?Q?vEI9sS+BbpPmPWYzC/l/NFSKg3rPXMGm2oPnjaRa4+9B3n/OyDvWE8Wu7c?=
 =?iso-8859-1?Q?33kUiWovHEMoUGpIPvtxqr9bUR5aGnG9Gp34YmW5+NYVP1yLqtyq/BEbbX?=
 =?iso-8859-1?Q?D92rpCx4bcUii89GyveLg4+5uMX9VgJszNVt/M/m5rx2ClsY4FZGurZN7X?=
 =?iso-8859-1?Q?a06gB2NhJQdwfQU7rl5LdAR1G9ptZQTOyArlY0OjYgjeIOmVvRc9zotoVH?=
 =?iso-8859-1?Q?3oeprWJNcRnhMnNfR/I2uu8MBCzmvbZGZHyFwEQA8TdxkOzhq8GoERsgUE?=
 =?iso-8859-1?Q?YVHUtdEV0ZknG374orv8FY60yT3QMhKGGmn3fFbx6tWCbGwGJW6N6/Q40d?=
 =?iso-8859-1?Q?nrBFVeo659m4znuQc4o3FwXgIKu+Glc/xuLXqqCak85pVJJPsqnLwk4i51?=
 =?iso-8859-1?Q?tppsR/u/wU8HwZyv9MsoCbHvhlTk0aW13vMkGPkXKC6m65aMLF60qKgFid?=
 =?iso-8859-1?Q?W/n3gYptiOy/OT5kb4UMuD2BnDoqOyHOFAIh2EPhLNHZ7+o8Ql8w6met/4?=
 =?iso-8859-1?Q?RrPgO72vx4G2kBE54YlW0uOoGg5pcIGmmslhmqJh5qGU3Y1oUBlDYMdOJP?=
 =?iso-8859-1?Q?Hub2jeLHknM1s2SibURSBl5osaxyYDXuma2Kj/4++2G6hNOsAbeiNh+Uuf?=
 =?iso-8859-1?Q?OBYziRJgb/gvg2vPQQc+T9GtypesG7yGmgOZDZ1MAsc/csMX7QpbXtUPuL?=
 =?iso-8859-1?Q?JLKRrSCmURNZusa5B1Ib5OqtYMb+EIIYNS0Nikrday9BYbhy8Xxz9PtDth?=
 =?iso-8859-1?Q?EVQx46kz4F9Pth2ZN8H9iYC6lntsJsoJInoANSrHYLbqyr0AaSMBFpVdk/?=
 =?iso-8859-1?Q?cp9CzP5Rwjo+550nxpqSC5b4wxu1mBRO9TC+HPm04WCDU/3wqZa7R2ebwH?=
 =?iso-8859-1?Q?ThNnkJ/1lK8a0ZZqYyYIRBhxbON3ZHK0f0CsVKWo8y+Ql0O4qQSrDW5MYA?=
 =?iso-8859-1?Q?sdG6u6yx2yH1P/4E1IX42aLj7vXSC84x16v5n6qX7Nod5uudRTYY1J0Th2?=
 =?iso-8859-1?Q?NMGrac4o7Kgoqz7VZtAR34i6HxqAL3MAT640QAMK27wb2hyPOsr0SnEWg2?=
 =?iso-8859-1?Q?ZZCBNtrxH4jrN4igLLpc8ruAHWUFp3oCYMpgxtgAvgjTgvkCaPCv/o1xpv?=
 =?iso-8859-1?Q?wPehev3po4rEmcjnF7ylQsleRxlL16ptpBQjjgL4QYS+BYLT68H27E29jK?=
 =?iso-8859-1?Q?I6iP01HylD8j4XE046INcPgUwi5iERVoxr12JQpSQFVASq3iJyYoP+k7Ah?=
 =?iso-8859-1?Q?ktMLzQsizdk1c4YQGBqYvm1LLHNmFW3hdtVkxrn+FOoYHbIEQdEk8U6qRk?=
 =?iso-8859-1?Q?Ip4Fsft/rW2kxmsL2Rj04qIu/Akv83vTwj0GBGSuQrF8yWuZ5h3Q2lrQtE?=
 =?iso-8859-1?Q?QRVUaBGgYwx0szBsOfYXWZdFarkFvF1tNzoBI5E2vIBKRfyAT3OlJUY4BD?=
 =?iso-8859-1?Q?W2sY4zQ3l1Qng39s/jQ+D3mc/vHmFUJ9G9Yh7WMJYcFU5b2tuZFzcQ7scK?=
 =?iso-8859-1?Q?RP1+fBp5aJ2Quvi+t4iJaKfG96pDO29aWopsjdJuA/imAhoAe5leIGD3GX?=
 =?iso-8859-1?Q?6lC/bgCGxgUxNdoMkWY7JL9LPQBKaIeJHi2dtkTuCcW2xf294rEk?=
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
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS2PR08MB9786.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 03c2599b-53ca-4e92-0c91-08df5998dfe8
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 04:15:23.5581
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: qXYUViRkPl25C3ny0ZwvQAcDPY3XgiqROviV6urXZa3SamBDA9qYI2PRlmuQv0Rgdj6tjsGSe1RY4oSeZaGObw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU5PR08MB10679

Hi Marc,

> -----Original Message-----
> From: Marc Zyngier <maz@kernel.org>
[...]
> > diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
> > index a148e80d0aef..6b5587330ae7 100644
> > --- a/arch/arm64/kvm/arm.c
> > +++ b/arch/arm64/kvm/arm.c
> > @@ -966,6 +966,10 @@ int kvm_arch_vcpu_runnable(struct kvm_vcpu *v)
> >  {
> >  	bool irq_lines =3D *vcpu_hcr(v) & (HCR_EL2_VI | HCR_EL2_VF |
> HCR_EL2_VSE);
> >
> > +	/* Leave WFI to reload the vPE after an IRS enable change. */
> > +	if (vcpu_get_flag(v, IN_WFI) &&
> kvm_test_request(KVM_REQ_RELOAD_GICv5, v))
> > +		return vcpu_can_run(v);
> > +
> >  	irq_lines |=3D (!irqchip_in_kernel(v->kvm) &&
> >  		      (kvm_timer_should_notify_user(v) ||
> >  		       kvm_pmu_should_notify_user(v)));
>=20
> Why is that specific to GICv5? GICv4 has a similar behaviour, and yet
> doesn't seem to require this stuff. Or does it?
>=20

> Why is that specific to GICv5? GICv4 has a similar behaviour, and yet
> doesn't seem to require this stuff. Or does it?

GICv4.1 needs this too. I reproduced it on a GICv4.1 host with
WFI trapping forced and halt_poll_ns=3D0. A Group 1 vSGI failed to
wake the target vCPU in all 10 runs.

The target enters WFI with VGrp1En clear. Another vCPU enables
Group 1 and wakes the target thread. But vgic_v4_load() returns
early while IN_WFI is set. The thread can go back to sleep with
KVM_REQ_RELOAD_GICv4 still pending.

We do request a doorbell on GICv4.1. But the GIC may use the group
enables from the last time the vPE was scheduled (IHI 0069H.b,
section 8.5.2). If it does, it still sees VGrp1En clear and may
skip the default doorbell for the vSGI.

On GICv5, vgic_v5_put() doesn't request a doorbell at all if the
IRS is disabled.

I'll handle both reload requests in v4. I'll also fix the race on
v->arch.sflags that Sashiko pointed out.


___=A0
Best Regards,
Jia He (Justin)
