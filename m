Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727511;
	b=vOxo47vaVFzMuTnbm0BcWkRvqp4zMlR3Oo5YvBq7V1tbXBsfXjWNkWPXlnAyWTTO4Fbo
	 Gk1AFcg9ha9xW+uClorFpi2vk2bppb/m55K7PCTqxwLY9MGsL8FVmMDcG7xvmtAQdbLPY
	 l+wRTr2M2YhMNbZDLpu7WsNXQvBbZZS0Pw1VYWi5HSu7W554nQQ7oacN5jFFRhg3VP3Az
	 btRPmBCkwFfr0xDeEA4xaJ2yZiHksPGApp/oAxdoL1eZvKOb3yCANh+GPJv0nnIOtrRka
	 tqrnRz8VT1NeMFnRBRc5h3gAYEDMvBY/JsbQIzjYFxi+CMzRJNHBkrXnVtLnlRylKUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727511;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=K8csWdxbYQXR4iweqwCcKb2NhxmlG7BJM0AezT1FFUA=;
	b=BnIH25GjAoBaYRV2rMtIBDIaXuT2vvGTZ4/s85bhkDcjRgXDLNA0inNDzWsqZC/s2YqZ
	 iciMCyaCXQQ8OikZT3vRIuKl1L8Ihxlnk/FjY0Yk1zYJqhoOmRTgTmGtEyVlB3YF62X9o
	 s7rOve8vxWtFbV0UnkgiQlUiu7gADDDw3PIQLHpAgBF9WxqLotIdbIJjW5rpF5Ltn2Ole
	 XsK64oVLMmAeFVsZ17RMloIzZMVkAz/gDonaJG9naLTXHeLaD4tf/ye7kajl3sAkExkCD
	 JBYg1nQ+1dABW2xGS7A+YcuLRreENoSxRcVOJfO7w2PGbFQdNY+F9Erii8U8wjx0pnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Gi/Omf/P";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YCh7h09G;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B2C9606A33B
	for <kvmarm@lists.linux.dev>; Tue,  8 Dec 2026 10:58:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B2C9606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gi/Omf/P;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YCh7h09G
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B886mkw1745464
	for <kvmarm@lists.linux.dev>; Tue, 8 Dec 2026 10:58:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	K8csWdxbYQXR4iweqwCcKb2NhxmlG7BJM0AezT1FFUA=; b=Gi/Omf/P/sW++81D
	+L6zv+4RCrnknassgENJMK3S6DbSGV3tbBfPsXr470mpnwiz8nRMNK9R0feXumVQ
	+djWCB47JGjNORshwBG6GN6KnsZyhl2XdkU7f7JYmL1pqilLJ0+ltS+QsrdKxrrv
	s5s2mmWfNpeMG6JdiNB95HRP2D/kLSp6cHYI3P+sp5yGbOFZJoTY1pUKkcwtxmeL
	y4MuKSAu2s8+dpfwSgma8IICo0VEodPnWY34slHBrOgS+PY5p+/780PQh7IC/mFl
	zjuRwAK61FDFQNv6ykoEsgAN3pcOzbvE8shQBSILrHBYtk685Nc5fAFh+JwnyIds
	Y7Ucsw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3erk3v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <kvmarm@lists.linux.dev>; Tue, 08 Dec 2026 10:58:29 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b505a2bb1cso3966453a91.2
        for <kvmarm@lists.linux.dev>; Tue, 08 Dec 2026 02:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796727509; x=1797332309; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K8csWdxbYQXR4iweqwCcKb2NhxmlG7BJM0AezT1FFUA=;
        b=YCh7h09Ga+APQ0dMj9cQiIChIQ5BTY6uxEr5NqWCGuFbqT0wz7qTqYlF+NzPVD5nT9
         CBpq+jZ9Izn8Umca650nxYKLAZySTlk91xEhV/bghcLd0mvvrfijazlJGEhyyiv8b6Km
         1v1UiwjJKdFGZQst/wFdo+M8F4ILhcCMuZeF76lTgrP4gQu1L+OL5Mo+yXrznU6tUIbY
         sjXf7a74wVQc42lIY0z7kfdY0ZeYWxDz+M6gCrFFLC+WBlbfOw+eCHn4216aiSLpiMCW
         xwMsv7BoBbcxOl3skSIjQ878MXQr9heEX02jJThKxh8mBTIxKXu+H9bfihVW5Rqf254O
         +4bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727509; x=1797332309;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K8csWdxbYQXR4iweqwCcKb2NhxmlG7BJM0AezT1FFUA=;
        b=iyQ8iQYUv11GbUwoYQv3/W56F+g6YCgIyzmNs8atoYM0hkA3OkXD6KQ+4OUbGDoyAc
         W5n+xWLMW3ux2CsfafknkN1mYaBnpNtjvhZzIavQN1rOsTAeLjQrv8mODCRUkvb3cU83
         ehnjk4IvlOSAckB0XCdkjiU4YQaqOcN20iy7D0npR4uQwNB8FfT6E9y9PkFBgagABoSa
         Ex58dHOVtDAjXH+4XvI2d++64lHXp3hLiLBoRGv4ZTwFY2t5qyIotY62bHL+QNvYGJWt
         fmvMOrxm0F/Qr5OFPkFMXdXSCsZLzZjb2q5boTpsFiwXN2VG8gYROYftGYF3cjiekCiC
         AHZA==
X-Forwarded-Encrypted: i=1; AL+hErFUxLoS9irFTnbhC+WYCdPiRJ6FfMn9ma1lzVsQcp4r0BnNRsmzQGTblvJWNV2uaE7XKjRjM7E=@lists.linux.dev
X-Gm-Message-State: AB4q+uGh/XTT+95xILVyxFsrWP+QE1DXUc3PtAHO0x/XZRvzeT8wQ0pq
	uDcFvxCwMiBWA11r7JB85h9O53ZFYmYndZNq0RI8Gmpo3+2UCC0H2RiA+d/LBnvZoOKzy6FRS9U
	UMjddsRkjJJJ3ZlTjiKcem60VSOowjaqLEc+w06unNnrGo89+yCJYutCSAkg=
X-Gm-Gg: AZFdTZdxF6VVn0kkJGbWI1Kvv3vBr6aYZz7sg4HF0zchLTCqUvyaeF59wdlEeVJS1VB
	L9EzDQ0f/1kNTX5Arf8vVhO8KMKyGJbR2uaCWOkNbWYTHkCmoOmVb9Y098/64EI7STlHzUmGuVi
	kNMOzvob1hxOr2mebJ6LeXSM5T5w9tBZiESLkEqdG/Uz+cbnI883uFcEzo3rFPOqD7a31Wzym2L
	W8tGA4t4MSHY783M8YLZXslUJ4bWfOtcp9uF55by7k8s8AUYktXVpEI0a2tSnqib8prGLQAFZMd
	lHAPnBicRjzXV1Q6BpzkvLldROcroJjMNS33qJt/NVLQ90nAg0qnxmnYrGndviY5whfMBhe+svh
	FbD7vwUkRqDQ4LhcQpW/hu3dNqwGucp0KKuy8BlXnHl70Sy3AyGJcqDv2v/uoJ1ddD/gSNn7c5u
	lkQ5wBUJBpB/SpQhiKmZZXMPhsFFeX01gtCNkVZ02PYR69inRvQFfa+kLghxIK2xPdWai2
X-Received: by 2002:a17:90b:1652:b0:3b0:a7e7:68f5 with SMTP id 98e67ed59e1d1-3b5e054f79emr10689162a91.7.1796727508759;
        Tue, 08 Dec 2026 02:58:28 -0800 (PST)
X-Received: by 2002:a17:90b:1652:b0:3b0:a7e7:68f5 with SMTP id 98e67ed59e1d1-3b5e054f79emr10689132a91.7.1796727508258;
        Tue, 08 Dec 2026 02:58:28 -0800 (PST)
Received: from [10.79.116.171] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd047b1sm3831768a91.2.2026.12.08.02.58.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 02:58:27 -0800 (PST)
Message-ID: <5b839140-8a56-409d-a418-1cc03656d2a6@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 16:28:19 +0530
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
Subject: Re: [PATCH v6 00/11] KVM: arm64: CCA: Prepare Realm memory management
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
        Kohei Enju <enju.kohei@fujitsu.com>, lokanadha.r@oss.qualcomm.com,
        Abhishek Kumar Gupta <abhishek.gupta@oss.qualcomm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
Content-Language: en-US
From: Abhishek Kumar Gupta <abhishek.gupta@oss.qualcomm.com>
In-Reply-To: <20261204115725.45272-1-steven.price@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: vfJ5D1ZHQnP6n14PgeYCPnpSGXpoGHMb
X-Authority-Analysis: v=2.4 cv=QaTzLcbv c=1 sm=1 tr=0 ts=6b17e2d5 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=7CQSdrXTAAAA:8 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8
 a=Lp_qtGzt7wxX6MAZbs8A:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
 a=a-qgeE7W1pNrGK8U0ZQC:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNiBTYWx0ZWRfX3FkmjeSobggZ
 ZswspZrnQJ5+y7mLblouYBeEouX2RWQXY6vnPo8ticAZe/1lswEzdme71v/muT7fn98dG0So7Gs
 GQROTAbqgId3yZl28hz340mzLabGZi0=
X-Proofpoint-ORIG-GUID: vfJ5D1ZHQnP6n14PgeYCPnpSGXpoGHMb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNiBTYWx0ZWRfX1W45FabyGDNw
 aWneacaLkT6GbSn/RUuHdZ9Zu8Ll8LWS08Q6BmPirML2BUi7g6JKVCl9e8+UUdiOa/QH0DQMIM5
 2s8dV9mIGgPaL9ru/qmk72j496gXu3bfaPDLg+Zv/4uK1S49HvfQszBPrcPmeda1a3N3Vzkk5wG
 pS+Sp1QQJwD2CnOmbvDHTDcKr4OWZN4Ii1aK7KPD/tj+FuJDbHnweyb5il2L3vjSJ6Kv141Itlx
 yTfUt4U6s7solw3IcX7MHv46rxL64mYODTWBBlehcZls35zdZi614jpZMd7yUziPr8gpF5O9ugR
 jRtJ/OWrQKgVz0L4j80HtGvomzcwbIvAs9WOk0KJyBY/DcAfijv2q8wNwbLmjFyNf3sWUKtkODX
 DHkmcMCIaf0D2HBmUTEE7jBTqscVivNFoS9WADYDPEmPOjog65aUrZRJ78lCwKPRfNAVZVAb2XM
 nkqlyIvHqf3WXaNzp3A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 bulkscore=0 suspectscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080036

Hi Steven,

On 04-12-2026 17:27, Steven Price wrote:
> This series adds the memory management plumbing for CCA, building on the
> basic RMM support [1]. Thanks to everyone who reviewed and tested the
> earlier versions.
> 
> The patches introduce internal Realm VM state, prepare Realm stage-2
> setup and teardown, and provide RTT mapping and invalidation helpers.
> Realm memslots are restricted to the lower half of the IPA space because
> the protected and shared halves alias each other. The final patch
> connects the helpers to KVM's stage-2 MMU operations.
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

We tested the v6 integration branch [1] on our internal virtual platform
and successfully booted Realm VMs using both kvmtool [2] and QEMU [3].

We also ran the kvm-unit-tests [4] against the integration branch. All
applicable tests passed, except Realm PMUv3, which remains unsupported
due to a known RMM limitation. This is expected.


[1] https://gitlab.arm.com/linux-arm/linux-cca
     branch: cca-host-mm/v6/integration
[2] https://gitlab.arm.com/linux-arm/kvmtool-cca.git
     tag:cca-kvm-v20
[3] https://lore.kernel.org/all/20261109223110.1619504-1-mathieu.poirier@linaro.org/
[4] https://gitlab.arm.com/linux-arm/kvm-unit-tests-cca.git
     branch: cca/v4

For this series, feel free to add:
Tested-by: Abhishek Kumar Gupta <abhishek.gupta@oss.qualcomm.com>


Thanks,
Abhishek
