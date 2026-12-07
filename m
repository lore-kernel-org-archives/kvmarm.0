Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664430;
	b=ILuVpnDpgbJYubyWIp9p+IJogTDYndw5gZz1iQp3VZ+DXupfW8rIRd95jO2FkOFIrLqK
	 u+5myx49OXO93RiMOqtVWmBOFS4xdDdpPBjwGS6hFm4mnB3rGh8RIA0TOE8prTGJGJ2uO
	 cBl9I5F9FEjz/EhQR7oJsSLP3L/gX1JyjfI9rZ7jxu62NocPMEcEuYVibg0A1b0VEkx5C
	 aUBlvid+Eky23wteH3U1GqjgxFJSkVzhVkJt8BFS87QzNZEzuqVMvsydrDwbgRWr9F6/+
	 tGAcqnmEmDuKMC0YmcR7NS+sgeCjLYb3m3VlNzedcFYf1CGbIxRv4SkTyWX6TXQNsWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664430;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=rovCWc8fRLJFaj3jwBnHa+pOnmNwZzT521InUhOsaIo=;
	b=DfukSJQpy6UGQDMDdQxaD/apsSWXzWCamU28tQVDtrQfZZzVKEt2pfkB5BnW4p/4WbWR
	 5KImhGH24T7zcK5+UQlP5/vXii2cc5QiF6aFHtKKkZ8ApQIs0Eyt8M/yvOoulT/ozL9f8
	 FdwCkzHMIBs2jcf08L5rK+w3zgngts3G0sgxK7/53PGyKHpCXplqRE1rPDAlN1DSnNAFa
	 bFzwKXcWgVgYO1PbMt5lW2og5ccSgO4MsBBKJt0W5Y2Yt7pzm9+lMSM7BRaTYJ6iPhROw
	 MQayfDOCJYZ5jj1SNnGKw8AfjQZS5shjGoxwT/LMbKUxdH0+DEYs+FMIPH71C24iNTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bwBmDp7w;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZVOfrFst;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14EA6606A339
	for <kvmarm@lists.linux.dev>; Mon,  7 Dec 2026 17:27:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14EA6606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bwBmDp7w;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZVOfrFst
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GV9Np2338029
	for <kvmarm@lists.linux.dev>; Mon, 7 Dec 2026 17:27:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rovCWc8fRLJFaj3jwBnHa+pOnmNwZzT521InUhOsaIo=; b=bwBmDp7wZpEpGJgD
	n6+XhDokwtz1fXAFdv82PZvc1IjbP57U+/DhzFFv2bJIKb4H5M0ZOhfcZ5MvbpGH
	deQGChgWZ8Iw+/MBJxkGDcdf6Tc8TdOYw8KzUt/fdtTJc4BQJ9C9eHfBFP6pZwBe
	apsOFVH4fszYrxq2fVA2lQemK1bloUk3FOR+CVSVyEaQoqdgZPh2+qsGwW7OludQ
	52+6RZZatle8lM+clvAvgHIcJB4iKMP4gIb8LeUdcKzOBz1LUAwIwISvkDWY5nIn
	VozE6z4n6Ymdwjceiq93hs54chXMnfVhgWn/TzE225Ppjdiv8AxsvL++j0+IXDfH
	yy9a7Q==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqshuhs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <kvmarm@lists.linux.dev>; Mon, 07 Dec 2026 17:27:08 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1383723dfddso4991007c88.0
        for <kvmarm@lists.linux.dev>; Mon, 07 Dec 2026 09:27:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796664427; x=1797269227; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=rovCWc8fRLJFaj3jwBnHa+pOnmNwZzT521InUhOsaIo=;
        b=ZVOfrFsthbi8p2c5zSVKtiAZ748WYthsvZtHfU4x9p1wWfwEwDcE3XpbBzBsBZ6e/k
         ltaDkOPexfTqCMiZc1cj6NDCjx6lm0OqBqprPlilKH4wnWdx/ALhXWEs4q2Epaly1028
         csf52FkgQFQXY3RYuHcb3doIeosyaB9hlcLhsgMhAkNTYVeH41OoDiNkHNz8no/B082S
         okRogKgPUa3fZWVd+pK9+Pqb54Lwj60xV8jQnjLDlWBRx3HUsVelfMbpvBbnpEbTaqNG
         hIzJ+uTgPVtrpY+k0ifOIIibneB3ixv1wLW5gRk3zuHlAlF+g24mdSm3J8TsqAZbENdL
         AfOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664427; x=1797269227;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rovCWc8fRLJFaj3jwBnHa+pOnmNwZzT521InUhOsaIo=;
        b=aRFGwTOms+MTID5hfR1CR929KifwVNraGdxcpj/LfkWRdll06Wc2ogqmdt+g0uf0fT
         qrRZUrk6+F2g0CayQGhTVDonWbLQ/Vfr2vCctmf5743UO14ApaefL5ZXmKSzXEaJ0meA
         n1isWnc4hS+qhxood2zNkmCDdV/ulOg8CBrbOiQkdo618NklsCMuorZhAb4+GBnHf3W6
         lD29czzy+ipC0u5qT5W7LN0pUji7TX0TBhx4IacvhCxl3tYmBky1OFXfrw3QyaHYc9PV
         uSecFKZpUX2GD/ofzb4rA5/F4LEcMA1eqDd5tQJ6OoG8qt3jOjneFoqcXHFTe1Xu+X9s
         FmEQ==
X-Forwarded-Encrypted: i=1; AL+hErHQzJA/khZ/CuNrohZmedyaVTMYXcozj1u5XJC6z/QX2/ZvhcCHkOa8kS6oHezxTXmJDmHqSlY=@lists.linux.dev
X-Gm-Message-State: APuU4Z8LlqWlIrfe+AoMs7HKjK6KELFr1esrxEHekIdBljIoClGz7N7X
	eI3YXCG9H0oahD5/+g4Mb1uxQLet7oWrZZxWhcdk60Z1PVgNpomPHsGjLiW7HoAaeAo/f0N2+QN
	zerAjbAoB/jo5tIKJdOA9g+sFE5XWy4ti9Cuaynn8LS9IuC+2vEzTIfwww08=
X-Gm-Gg: AZFdTZctSOtpvrwRRBPhYk0ojh+C0/r27/x07YGZhq+FO7zNEJNkxdZ9VxhglhYTEUb
	tJAaszRR/iAZh9gtzt8ty1VzOsc0Mc1sbPzm4E0HM9CTIp7j+YvYS9ft/JokNo/JTKB6p5mPAzt
	SVmdH7eK1YzHjO40njihkqAvn32CkbAe08IgfA16N4GJJ5blr8S5svuZowhBlMdKs4btRf2cMxs
	Lf/kc2reMqLuGrYpTmYV1y3gFVK1TE6HOFJb4vYk82NMQMmcYLlJnRTAlwWe6Dm3Nxoo4w0c8jk
	HPItHT02eYvTq5YPVsLK2qLLeoUqE73YbS62/hZRebPCoy2RxNt0wUWkcyDL/0yjjbvaL2xTOAS
	+M/oPa4FotGkRmiWvLzk5ItQ3J5iUpb86M2p1Wj6wsEtIp2nqaowTXx/Zy5n0Qj6javFnXmkw
X-Received: by 2002:a05:7022:b152:10b0:1b5:8f84:57c1 with SMTP id a92af1059eb24-1b5d70f632bmr10662033c88.21.1796664427314;
        Mon, 07 Dec 2026 09:27:07 -0800 (PST)
X-Received: by 2002:a05:7022:b152:10b0:1b5:8f84:57c1 with SMTP id a92af1059eb24-1b5d70f632bmr10661993c88.21.1796664426775;
        Mon, 07 Dec 2026 09:27:06 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6480265sm38740832c88.14.2026.12.07.09.27.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:27:06 -0800 (PST)
Date: Mon, 7 Dec 2026 09:26:59 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev,
        Suzuki K Poulose
 <suzuki.poulose@arm.com>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Marc
 Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>,
        James Morse
 <james.morse@arm.com>,
        Oliver Upton <oliver.upton@linux.dev>,
        Zenghui Yu
 <yuzenghui@huawei.com>,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Joey Gouly <joey.gouly@arm.com>,
        Alexandru
 Elisei <alexandru.elisei@arm.com>,
        Christoffer Dall
 <christoffer.dall@arm.com>,
        Fuad Tabba <tabba@google.com>, linux-coco@lists.linux.dev,
        Ganapatrao Kulkarni
 <gankulkarni@os.amperecomputing.com>,
        Gavin Shan <gshan@redhat.com>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Alper Gun
 <alpergun@google.com>,
        "Aneesh Kumar K . V" <aneesh.kumar@kernel.org>,
        Emi
 Kisanuki <fj0570is@fujitsu.com>,
        Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Kohei Enju
 <enju.kohei@fujitsu.com>,
        Fuad Tabba <fuad.tabba@linux.dev>
Subject: Re: [PATCH v6 01/11] KVM: arm64: CCA: Introduce Realms
Message-ID: <20261207092659.00002784@oss.qualcomm.com>
In-Reply-To: <20261204115725.45272-2-steven.price@arm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
	<20261204115725.45272-2-steven.price@arm.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1OSBTYWx0ZWRfX/Mbscz+MSiTI
 BZTC5yc1Y+SyxpLYN3R+1t+AJmo8De/yBxONEjtcs9M5sw6GNPvwGBLz5ylzTZ0635WyJMxXMjc
 Ww+vcPDLPK7ypUBHvOyKNnKjENPCAHQ=
X-Authority-Analysis: v=2.4 cv=SJfXx+vH c=1 sm=1 tr=0 ts=6b16ec6c cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=_pEN6Og6HzJnBrj4nYkA:9 a=CjuIK1q_8ugA:10
 a=Fk4IpSoW4aLDllm1B1p-:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-ORIG-GUID: _XCaZpT9GaRv-3DD26_bcmj1boB1uF86
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1OSBTYWx0ZWRfXyILACf5Ud6lq
 tBPrfr6bIMlHDrAQqrp84ULzAicNjOzXrsUusXdlS/dxU8EqYpsG7AegH9m5IXa5T2nXwQyl0at
 81lgdJNi8VfFeKu+cGZJ6+jm1e9Kar6R1nLngC9iWH70qm8mAjHl/H3FJ7ujrhW+4RTasG3Oscf
 xkTfRuyRBznHDOaIpecela2h/VpK56i4gW5+VcIRgez2e7PbyIImu5/40wtueYcgpqnhc3+nGsq
 oLtTmkzn60zH8EYrl9AtLpmG5mvioMZ9jQVZR+sNz3k6cr+YXLwUjhQ2yM0ga8ZUHCRchWwV/M3
 jgCEGXNTLCXjHTxtJlAkIeHMmUF712jYJrNARCjSxxB/uccgo1WgGOmT8uM9gEDSFvjx9EgAvDf
 Wqfev+N3xWTzha0kwKT9SbDFaHHreiOaXJ/BNOao6Ml7d1ejOHrowhGOiQYyWIrDZQWLEYxRNEo
 KDSY+OnOYZB0EMY8YXw==
X-Proofpoint-GUID: _XCaZpT9GaRv-3DD26_bcmj1boB1uF86
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070059

On Fri,  4 Dec 2026 11:57:08 +0000
Steven Price <steven.price@arm.com> wrote:

> From: Suzuki K Poulose <suzuki.poulose@arm.com>
> 
> Introduce the Realm VM flavor and per-VM state tracking. Realm and
> protected pKVM states are mutually exclusive, so share their storage
> in kvm_arch. Update pKVM callers of the protected VM helpers to
> check the VM flavor.
> 
> Realm VMs cannot be created yet; RMI initialization and the creation
> UABI follow in later patches.
> 
> Signed-off-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> Signed-off-by: Steven Price <steven.price@arm.com>
> Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
> 

One really small thing inline. Otherwise looks good to me.

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

Some colleagues have been testing this for a few versions now but I'll
leave them to provide those tags.

> diff --git a/arch/arm64/include/asm/kvm_rmi.h b/arch/arm64/include/asm/kvm_rmi.h
> new file mode 100644
> index 000000000000..67f16793b4d0
> --- /dev/null
> +++ b/arch/arm64/include/asm/kvm_rmi.h
> @@ -0,0 +1,59 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +/*
> + * Copyright (C) 2023-2026 ARM Ltd.
> + */
> +
> +#ifndef __ASM_KVM_RMI_H
> +#define __ASM_KVM_RMI_H
> +
> +/**
> + * enum realm_state - State of a Realm
> + *
> + * Mirrors the RMM's Realm lifecycle states where they are meaningful to KVM,
> + * with REALM_STATE_DYING being a KVM-internal state used to prevent further
> + * requests while teardown is in progress. KVM does not track REALM_SYSTEM_OFF
> + * or REALM_ZOMBIE separately as they naturally lead to teardown.
> + */
> +enum realm_state {
> +	/**
> +	 * @REALM_STATE_NONE:
> +	 *      Realm has not yet been created. rmi_realm_create() has not
> +	 *      yet been called.
> +	 */
> +	REALM_STATE_NONE,
> +	/**
> +	 * @REALM_STATE_NEW:
> +	 *      Realm is under construction, Realm Descriptor has been created,
> +	 *      but it is not yet activated. Memory may be populated.
> +	 */
> +	REALM_STATE_NEW,
> +	/**
> +	 * @REALM_STATE_ACTIVE:
> +	 *      Realm has been created and is eligible for execution with
> +	 *      rmi_rec_enter(). Memory may no longer be populated with known
> +	 *	contents.
> +	 */
> +	REALM_STATE_ACTIVE,
> +	/**
> +	 * @REALM_STATE_DYING:
> +	 *      Realm is in the process of being destroyed or has already been
> +	 *      destroyed.
> +	 */
> +	REALM_STATE_DYING,
> +	/**
> +	 * @REALM_STATE_DEAD:
> +	 *      Realm has been destroyed.
> +	 */
> +	REALM_STATE_DEAD

Really trivial thing...

Whilst you may expect there to never be more states, it is common convention
to add the trailing comma 'just in case' unless it is a terminating entry such
NUM_STATES that must always be at the end.


> +};
