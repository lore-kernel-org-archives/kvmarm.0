Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935207;
	b=bmW6ESQEdjpmDuE4UzkMpLU/Jt3FVp/XgfZYysIivKP1x0+j+inhemRrjQOAwvDwHFvf
	 bdeWNaL7z7xX8A4F0kmKyQ5SbmIIRM+2CdeeolDFJQjN7Ktg3i2FHomY4JX3BZN4tweGc
	 B8zF2AL862sntoEJFBMr8EGAL0eiarGI+omrAJak4Cj2S1+JgLH3eEHjdlUyXJc8B9zkO
	 2gDK2vAhWFZzjsWLc01O2+lEJIFGGxZ/8aeAyoNgMbebXUCSoNdqvQ627tFqa/kLDs5CH
	 c5Ot7lQGLd8WjPJzWXLvMd164rlYmHoCvBNP6U1etyJKBZqFT0AhSmjcHgqAjmZK8DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935207;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HPROSZTnaUGA7MaTfoqgvg9dajM1eBNZ+SxEaqyxMj0=;
	b=5RKAo8jSZJ7f24OHDfB+sk0aND/lJ1iTLwWMmjuhCdfJqIwn5lyAW91hYKeA7SK+5/fn
	 4gB+qutj2kjOL86FP/7r+8IByF0nckOJIHjYJdov/Z6mxdw0kYLElWFiDDybDqXHIDB9A
	 kXHgzo06gfE4LNNZcvSuR1MT/y1xZrw7Jbv6BfxQbiBu/fwlVc448WQzgqd2pG8uCmdEM
	 RjVv8KwXrnzs8PmoNaB6qoBTTjgc6zunjjYrVmV2JUseRAVLtylIf8CabnF4m+GYQFVE4
	 s/w4eUYX0RUWTEFaQjA2bH+XpGvPk+hQ2EFfA+hIZIHcLy1h/nfVUxi08mSCOWn6Kpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jz2Qx31N;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UTwGxZNu;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE8EC606A689
	for <kvmarm@lists.linux.dev>; Tue, 22 Dec 2026 10:26:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE8EC606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jz2Qx31N;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UTwGxZNu
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BLKc010077
	for <kvmarm@lists.linux.dev>; Tue, 22 Dec 2026 10:26:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HPROSZTnaUGA7MaTfoqgvg9dajM1eBNZ+SxEaqyxMj0=; b=Jz2Qx31NlmXuz1Ho
	OoSmVJFRJskmXKghERJZ54wEVGq0ugIW0tshCU2rgBVsdd+wFuXE+EPZeRSsT0wh
	VSp/mU7Sf18wvK+a8ri6h7WkjqtyyuHNVGflgAF1+aKwDvOYIwdVQ5a+vlxa/buQ
	bA4zeEzzsevjxhJvqRSeBnjnxzyQm+K2hbPkdXv7WxxiwevuXjjx7NGQswwdOU1e
	yz53ADMQMiO8tp9uG1mA8sEZ1frd5Dk0wdWbJt16ZeK7cY3LjBK3ktwh1t8TLmuS
	hxKZFvk5mCABZkHp/pRypUuxQOawwnTQR4C4NqNTLJrdprw2p3WPoSRPawie1C3G
	4R8okg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq63pkx4f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <kvmarm@lists.linux.dev>; Tue, 22 Dec 2026 10:26:45 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0ac2d8225so8125455ad.3
        for <kvmarm@lists.linux.dev>; Tue, 22 Dec 2026 02:26:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797935205; x=1798540005; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HPROSZTnaUGA7MaTfoqgvg9dajM1eBNZ+SxEaqyxMj0=;
        b=UTwGxZNuPmRfX56IFqTwyBI/3xkDfN52+t+iOncu52Dsf5m/KJPpjB7X9EkPdPzUft
         qx/gwtFyFaJyHX/fb7zMPmA5rjftQfFvrlpgX0Fg64GDi68YyAnidcBBll8JydrHla18
         O8rYGW+e/1PcI5RaOEaxX/cPKj8jXvjeZlYPg+wr33DPFTGC7Z2tIJzFxwTnkZioJU/4
         jO/NUeSkp9+8lWaaKKG8a2V/VkQ1S6oMhvbhXDNDxXeDCbrFZfH1FqpQHGOTs4u2N9Q8
         cTMzDMI5QHrX3O2tLCCG1KlqgQclUIPaDRyPDF3EfvdbsKdpcu/lq07y7v/c+Potjw4S
         TWXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935205; x=1798540005;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HPROSZTnaUGA7MaTfoqgvg9dajM1eBNZ+SxEaqyxMj0=;
        b=Su70IggM4bW+fMQp8n5o1BOGbpCP/8tltEOv0fevG66ZJgyX54CuIYqVjng/s3F7VT
         4AzE+RlwxLmnaxfxImXLIe1YW0Nmvc9WwwHyDelGNh/S8l0F8p6fw3RzJsZvxDiCic7h
         e7buzdKwDRzm2ghNlkjyp0s1qm+5J93K5U6at5UWy1bGwZdv9WA4KHj9z8UslhAhZpRb
         c603UfE7YRwUkdKCbpMjbDEjnwOIJ8sOC7HaiO+g8woW4VHa+41gaDUl/xqi8h8hVhJv
         H5rNkkl9NW4d1WlM/Ar8PJ6aBtpjJXCryc/OUQDSAWcwRu3hNsLMjT7kgaI4pHeN4qPz
         /NpQ==
X-Forwarded-Encrypted: i=1; AL+hErHsg2SEO/Xcdv2ow1xTN2/Xbn/MtstYIB9m7TPtF+U3cqRXm9lL1jA6Y/cPzzwU1p5VAdqOaEA=@lists.linux.dev
X-Gm-Message-State: AB4q+uHbVKiG3UJZBf+lGAfYJRCa2QD4vcgh+Y7ytgrYI/h4II1GAfw1
	0u+qpSIftO6PgTXhfh1J3m2rKSk+bjmt11fEgzISc2tgyd+ls6MJ0x207f+uQE0n9gcxekECxSG
	GsejHADMaUX/21YZ7Er6fYLoxn0Qo4rH1yJ+7iDaPZFkrFu3nv8WhN8G/700=
X-Gm-Gg: AZFdTZeCvMH96VOA7Nr/KDoHHtXpGQ0zI3QJDT7hEVN9Oj+2jxE7FwmJI6i3ifpvl3w
	ZWDOLpf0pAfhnVxN64G/RKNATRGLxMgLMciNgHgVYY1xAolNG3wV26hUcpPdkBo47K/oBPruElm
	wE/1E0DkPpP6qlS94eD2bN8835YYvrqaNw58y/PXV/AcQzjVQowdRvD9WMneXE6cNx93b3skJsU
	f/tB2IuIS95PKZxvWwlI6jCYCKpc4fy8mC8TMXor2xvswXcu4q/+XR+xyqna8f8L1PaM2maj+oF
	oWnrelJWh4uHoMlVa7rDN8/7zo1UvOP6xr/SoLANgE0ibZlBgEvLOxJzcOuhGZfnypLFs2koE4T
	M55QadmqeBJOAnUqHWyqxq+1nI9ihniQihgBw0HYi/9SdnKzIPEakUa0+s4zAUoHXwILSW1zPiw
	yVR06dKaWUZSRRYwS9/gA=
X-Received: by 2002:a17:902:d551:b0:2f5:9eff:3ed1 with SMTP id d9443c01a7336-2f77230e609mr13728785ad.57.1797935205265;
        Tue, 22 Dec 2026 02:26:45 -0800 (PST)
X-Received: by 2002:a17:902:d551:b0:2f5:9eff:3ed1 with SMTP id d9443c01a7336-2f77230e609mr13728625ad.57.1797935204776;
        Tue, 22 Dec 2026 02:26:44 -0800 (PST)
Received: from [192.168.29.252] ([49.37.100.177])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51a6e5sm66654615ad.55.2026.12.22.02.26.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 02:26:44 -0800 (PST)
Message-ID: <b13e28a9-5b10-484e-8dbc-826dae7cd09e@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 15:56:32 +0530
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 00/12] KVM: arm64: CCA: Prepare Realm memory management
To: Steven Price <steven.price@arm.com>, kvm@vger.kernel.org,
        kvmarm@lists.linux.dev
Cc: Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>,
        Will Deacon <will@kernel.org>, James Morse <james.morse@arm.com>,
        Oliver Upton <oliver.upton@linux.dev>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Zenghui Yu
 <yuzenghui@huawei.com>,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Joey Gouly <joey.gouly@arm.com>,
        Alexandru Elisei <alexandru.elisei@arm.com>,
        Christoffer Dall <christoffer.dall@arm.com>,
        Fuad Tabba <tabba@google.com>, linux-coco@lists.linux.dev,
        Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>,
        Gavin Shan <gshan@redhat.com>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Alper Gun <alpergun@google.com>,
        "Aneesh Kumar K . V"
 <aneesh.kumar@kernel.org>,
        Emi Kisanuki <fj0570is@fujitsu.com>,
        Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Kohei Enju <enju.kohei@fujitsu.com>,
        Abhishek Kumar Gupta <abhishek.gupta@oss.qualcomm.com>,
        lokanadha.r@oss.qualcomm.com
References: <20261216161749.161009-1-steven.price@arm.com>
Content-Language: en-US
From: Abhishek Kumar Gupta <abhishek.gupta@oss.qualcomm.com>
In-Reply-To: <20261216161749.161009-1-steven.price@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Su0Fe/O0 c=1 sm=1 tr=0 ts=6b2a5065 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Cmwc0JzzMSWl/HcFgLb0WQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=7CQSdrXTAAAA:8 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8
 a=MBirfsQ9oNs_yyUvCO0A:9 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
 a=a-qgeE7W1pNrGK8U0ZQC:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyNSBTYWx0ZWRfX+436S3tzEXp8
 LZ5Qvx0ZFDiSA6UP6FIM9yCR8XPwMiN5rVEAiNJOIW6INYjemvyE/CK3buWRELHgzRELsNoYllT
 /np+LuGi5QDxK1jD9q6uH/G3kz/eXnw=
X-Proofpoint-GUID: ES_N__e1RoRe0KsvssvGUFU0qiD_olR5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyNSBTYWx0ZWRfX310wGN/l28uV
 8UlqqBH/1X4Y2edVVtJSY2yEI8Wg61GKgTgTdDsZUA7w8LskrtIfw6RxZzFInS3dWdi4mqh/COS
 waljpb2YDtR0jpgxOulXriYfg6hU8LQhuYOonPdk0YzrSb9gb0nX38QUyNyqU6FJgT2WF4RTTo7
 vjfZMTKFLgctl+ZKMayGamB+Gfhpv69h9MxKoO8v0oAn6KRFq8dxcG2gPd1hExQQKf5irNDyKci
 aR+SQ8urI+KDIZ+mn2bwOUELHtESGXAu4unvsKPftSMGbVWTvFVonebW+o8TM8LVL4aToPvMlJB
 /HCkMzymVAwsPropwBeUT242GdYyuxjW7OPj91/Tc4AdnRnfJol0chVgvorfCy34lumGw/zJNko
 ufsRLTO3TWqcL5diXy1w7KuqNsHQlFW/rJmtz8nza6DF4psiuyyUHaPikJzpBUZM5tdvrb5vbFN
 +UkAgpPORLyfFhHiX0Q==
X-Proofpoint-ORIG-GUID: ES_N__e1RoRe0KsvssvGUFU0qiD_olR5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 impostorscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220025


Hi Steven,

On 16-12-2026 21:47, Steven Price wrote:
> This series adds the memory management plumbing for CCA, building on the
> basic RMM support [1]. Thanks to everyone who reviewed and tested the
> earlier versions. Because of the changes to the teardown paths I
> haven't kept the Tested-by tags and I'd appreciate it if you could double
> check everything still works.
> 
> The first patch is new and rejects unexpected stage-2 access-flag faults
> for both pKVM and CCA Realms. The remaining patches introduce internal
> Realm VM state, prepare Realm stage-2 setup and teardown, and provide
> RTT mapping and invalidation helpers.  Realm memslots are restricted to
> the lower half of the IPA space because the protected and shared halves
> alias each other. The final patch connects the helpers to KVM's stage-2
> MMU operations.
> 
> This is the memory management portion of the larger Realm host series.
> Realm descriptor creation, REC entry and exit, activation, and the new
> uAPI follow in the integration stack. This series alone does not enable
> Realm creation.
> 
> The integration branch [2] includes Realm creation, REC entry and exit,
> and the remaining host support on top of this series. The MM branch [3]
> contains just this series.
[snip]

We tested the v8 integration branch [1] on our internal virtual platform
and successfully booted Realm VMs using both kvmtool [2] and QEMU [3].

We also ran the kvm-unit-tests [4] against the integration branch. All
applicable tests passed, except Realm PMUv3, which remains unsupported
due to a known RMM limitation. This is expected.

[1] https://gitlab.arm.com/linux-arm/linux-cca
     branch: cca-host-mm/v8/integration
[2] https://gitlab.arm.com/linux-arm/kvmtool-cca.git
     tag: cca-kvm-v20
[3] https://lore.kernel.org/all/20261109223110.1619504-1-mathieu.poirier@linaro.org/
[4] https://gitlab.arm.com/linux-arm/kvm-unit-tests-cca.git
     branch: cca/v4

For this series, feel free to add:
Tested-by: Abhishek Kumar Gupta <abhishek.gupta@oss.qualcomm.com>


Thanks,
Abhishek
