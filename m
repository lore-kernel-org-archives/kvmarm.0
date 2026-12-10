Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900758;
	b=IgudP9YHFikcqQJ5te5Sjv4gBQXeTJ4SfGMiXt+AFnwqj6wLU6qDYdzupz490apieNrZ
	 swBIrfNSZ618cpUNTbGRITRGKlE7XFAFYKHio3PwurNPnd4gFopbc2XZKETtsMYneB8Gp
	 4Tozj1WzGutHralBD/gSS3e6sZrB0zxfj1NZQNoq8LxXqR3/W7KgQT5XdgItVjxf5QdLi
	 f7u0+ibevFMj+B2yyaJxII1GWi2h5UZzCpir8oLnumV31wwH99vwwpYK4jujOUR2gUluF
	 4ABmWGAIVo/EGRxaN8Zffm9G22qsJgn4iJTj69KyAKveGU/pn25/34jYVImNn38jSFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900758;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZCG7dPwSwRaX98CDRexE/XKbGS2mFnRapsXmm+jbPI4=;
	b=39ezcr4k2GE5EWxhAIICFJFTusnsZ702XwwPMHglUAVaJwpvWNWJVm3ypKiO2juFiUSo
	 DLHcnwwyacrU78FIszvABpgS5byr531fvirR3kjzTpC55I9BIvVV8hpJqTsvxpqxtbvqf
	 ZPsAVQYdbdfjVa73l4E5sqpPxgQzu881Wpca/wkq2B5OZdPr5VVsWMVwEABWJV3jsIXx0
	 jYe/wX+VVjOmHyz5sXtgyQtWEsgjyHc1hTqzTY7xdSdCnDMGcfofpkXfJM4wFmVLjud12
	 nUWMswicITKo/RYT4WQ3MYDKqsZq5yowWLqt7DM0wwtSWbOtfWlnfGeloRefXpSTSKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eGCmQmC6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ESGTDGXW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82C20606A327
	for <kvmarm@lists.linux.dev>; Thu, 10 Dec 2026 11:05:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82C20606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eGCmQmC6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ESGTDGXW
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7DaMZ3135496
	for <kvmarm@lists.linux.dev>; Thu, 10 Dec 2026 11:05:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZCG7dPwSwRaX98CDRexE/XKbGS2mFnRapsXmm+jbPI4=; b=eGCmQmC6Ta3FAbRS
	iuPNMotcepOCZOeO1e6Ct/v/hv9qVx/edLdF05JPzB33DEZzWe7v/n65AAVcisdW
	jcRy2KpjqSBMXtT2AuUQs7t0/RvL2pXeJT84a9f9MUrBMz/YO7ij24kqDOrpJoI4
	WOcPoJ4qtm7m8386VuRVsa36Ib5wSyw0qNnNw6Pi23vHFwFESuPk9CzXICPHNgH3
	L5PLjm/KNFBrEYJC1KhrFUBxkhOazwuqQ3pBvn8LcoYO88nMbiiXuipPp7QdJ8he
	0msqK41mn+O3LSnDVw+ASQNpIZKmi0GHZZ/HWdLY7aP3x8jNNX2RF3X2KGtE29tz
	DgHI3A==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb523u3s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <kvmarm@lists.linux.dev>; Thu, 10 Dec 2026 11:05:56 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f04053e460so18878635ad.2
        for <kvmarm@lists.linux.dev>; Thu, 10 Dec 2026 03:05:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796900755; x=1797505555; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZCG7dPwSwRaX98CDRexE/XKbGS2mFnRapsXmm+jbPI4=;
        b=ESGTDGXWk+ofZNdoceG4hpWa6O5jnUto+tbTXD3AYe51acNx+s/QhJug8t9rJUXFod
         zYAM3ntbxfMA7dSi/O9nQPmB4R1UPzt4giJST0c6nYwqHbtkklMXA6BHFKmKXCt8GIZW
         09FEE8jAs3sZSnlj/x3q8T9rhM9JZaQmHutFm7DDib+RDVTqGi3Tz0p4DTkwxtAE4pP2
         QlbX4r3oQJ/ANNiRlyAsQwmoviU/4lQUFQzxE5uUU5aKMR1kH+avQO3Q+p7sdjKAl67d
         MtrJPAA5Bf3Fstc/W3IhM4fbIGEekiU9ZaaOu4TCk5zsmJUUTQFFDzNZqt6TgsD7fFdr
         LEpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900755; x=1797505555;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZCG7dPwSwRaX98CDRexE/XKbGS2mFnRapsXmm+jbPI4=;
        b=so5Dz6X3xb/2k7mvAm2boqAnhV7HbtTD/gdSQhg5o64Guawn4dOFFUwupBLvIYBKKJ
         ttNFI/tpsR4SDwIKiB4+2n3ADIjtIKkMhpXmHdS9kVMvwj7f46f6hP8+CgCeeU+d+AvL
         ua/wmleA1T1tfg1PJMFl2OL3ebVRr3vdSLJLzZDR6rvG+LhBkLd9/stUL3LK36t4UNdq
         oGUVffllpt1k/jngU5xZA8hey0ibxRD7ZJs2UaXLFzO5/5l4KPXboIxmQS3dudc0ezkb
         nNjnsvwrVR9Pw4mCuhGZueDHzz87OoDD3JfV9iBF8zcmauiCJ6Etzb4Qpaor3CngPk3v
         MgJA==
X-Forwarded-Encrypted: i=1; AL+hErHbvXbJMSAw+ASLfqRzfZBCwLoi+s1Z78NO9WLwLtYq48fuRKkRvxoiVEpLEzU6HpuOgo4NS9o=@lists.linux.dev
X-Gm-Message-State: AB4q+uGXcH3nPALNMFqKk/llqX0+TH4ov3gUwZEko4bo6bZoznE7U1TW
	Hao4d8mAGPiFb08dErJY0VFb7x1vI3LtOMQTs70XiaZVjqDrmbHSx1/A/OK7yO4/J0PdT+aAwrY
	TJ3dVhp1OdnXNj6hsrzbfmbgWdjWIFeiKaqlB38MqsH5I3YEeOZwFGmvmpQo=
X-Gm-Gg: AZFdTZfG8cao5e5EzHGkQdxG6dCkU4TJOocYH0Od9ZntvWMoNjMMEfYNetBS02/te8m
	ehAks6tqVSyVb/gGr1e5AyPYCAS2IQGJZl/KzV4+5+28co7lZmqhlSJXU+mkh0jXDmFP2UEpXMN
	mom6o7aXdJzhPcWgOeBmH5+7OoGNQ1krvSdSUQmM+I5PTvOGqnL213j6sN5SBpxNWFqOuYRQagX
	STOlgCxjTy+r3KvIYMDaC+T6rF6epT/Y7H3BdUixOH9WIdnVFI6ULC/zIxXo0ZhtF609FyWHheW
	PyRUD2qVDGub3y28xb/Cb22nusx/gLsrafYc9aol+oqd9yny5VhNXNDAPLuqd09nRqXT995jHUx
	nMTvqzdsYLbfu/gNNd/2A/lcp31CTJlS0AJqFgx9BzBHlb5yTbHz/TsjzmMh6pd/sfOfqqOOf7/
	6bcibRZz8VDCDeXGkmbMozQbOn7FqAPBIiFoC67plkilIxyqyEzvs4xwkCu+om+vSlzg==
X-Received: by 2002:a17:903:22c4:b0:2e4:a360:fcc6 with SMTP id d9443c01a7336-2f42c58c5b8mr60846995ad.35.1796900755469;
        Thu, 10 Dec 2026 03:05:55 -0800 (PST)
X-Received: by 2002:a17:903:22c4:b0:2e4:a360:fcc6 with SMTP id d9443c01a7336-2f42c58c5b8mr60846625ad.35.1796900754866;
        Thu, 10 Dec 2026 03:05:54 -0800 (PST)
Received: from [10.149.103.243] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b59eesm37780975ad.24.2026.12.10.03.05.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 03:05:54 -0800 (PST)
Message-ID: <dcf9220e-5893-4e15-bee2-74a5bfac63eb@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:35:42 +0530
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
Subject: Re: [PATCH v6 06/11] KVM: arm64: CCA: Destroy RTTs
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
        Kohei Enju <enju.kohei@fujitsu.com>
References: <20261204115725.45272-1-steven.price@arm.com>
 <20261204115725.45272-7-steven.price@arm.com>
Content-Language: en-US
From: Lokanadha M R <lokanadha.r@oss.qualcomm.com>
In-Reply-To: <20261204115725.45272-7-steven.price@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: yOwgFG6to1lBZJZwgQr01Y6wbtZQt5Ec
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NCBTYWx0ZWRfX8L/bm3d5z0OZ
 9j4bBF8J59JWHEcMuOxv7LqoQercCbFyyUQ3u2BmSnMA008rZ0XNgNAiG7YFJxuh2DIZzTqgP0T
 FGmUpc47sNXApzV8V18NynNa6WxJMdv8jyJZWskU2fCZkbwBUjv+jHFzYSzpkTP/xnCnWiJ/6dw
 oFTKZfRq6Ql+DW5zHQYvxyg5NJkXLw+QMuFptSqF7OXsReHE7V1WcCZDxvXtM3XRkIp2ROQNIsy
 JuaNA3gxJRNe/A9Whouhi9ojK4VLYeYE9jLitpqVRY7fTb0xEYjQxwr4yrMPKBsYNDRwRxUs/Zp
 2OngsEoQfOEo/oaZmgPGvf6KV46venq59iZYYnM0u6iaU8bP0TaW9+Ru7TgbOqrqYYktAGRlFM/
 2m85PvF5c9rclVskei4lDaBAcRmVcMvsWzpsEpXLAfSNpGXIpEBHLq2dZL/dUKS4EAGzcx+gUsS
 Nt8HhsL8zFyKg6tb+Lg==
X-Proofpoint-ORIG-GUID: yOwgFG6to1lBZJZwgQr01Y6wbtZQt5Ec
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b1a8794 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=7CQSdrXTAAAA:8 a=cHH7yiFQxKbe7uhbWCgA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NCBTYWx0ZWRfXz9uIZWK0JxYh
 5SfdYdLAmxXr3HX3aARZ1tdQpdaQ8icIvYHv177MHbSN/2bQK6PLxIK1BxxOVXmkbDp+zMdx3mM
 Hz5xwRxIH4N158mNmFeGTqgAD0EXJbs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1011 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100044



On 04-12-2026 17:27, Steven Price wrote:
> The RMM owns the stage 2 page tables for a realm, and KVM must request
> that the RMM creates/destroys entries as necessary. The physical pages
> to store the page tables are delegated to the realm as required, and can
> be undelegated when no longer used.
> 
> Creating new RTTs is the easy part, destroying them is a little more
> tricky. The result of realm_rtt_destroy() can be used to effectively
> walk the tree and destroy the entries (undelegating pages that were
> given to the realm).
> 
> REALM_DESTROY requires no RECs, live mappings, or non-root RTTs. Unmap
> the protected IPA half, then use REALM_TERMINATE to move the Realm to
> ZOMBIE. Destroy non-root RTTs before destroying the RD. Unprotected
> entries are not live and need no explicit unmap. Undelegate the root
> RTTs only after the RD has gone away.
> 
> Signed-off-by: Steven Price <steven.price@arm.com>
> 
> ---
> Changes since v5:
> - Place RTT teardown after the mapping helpers it calls. Use the
>    Realm unmap helper directly during destruction.
> 
> Changes since v4:
> - Clarify Realm liveness and drop the stale start-level explanation.
> - Fold the RTT destroy wrapper, use a scoped mutex guard, and unmap
>    only private mappings during teardown.
> 
> Changes since v3:
> - Match VTCR's minimum of two stage-2 levels for Realm RTTs.
> - Use explicit config_lock cleanup in Realm destruction.
> 
> Changes since v2:
> - Use the actual stage-2 start level and correct the RTT skip
>    granularity. Free SRO state on final teardown errors.
> 
> Changes since v1:
> - Tear down created Realms in both NEW and ACTIVE states. Fix the
>    RTT start level, page accounting on failed undelegation, and
>    handling of RTT granules returned by RMI.
> ---
>   arch/arm64/include/asm/kvm_rmi.h |   3 +
>   arch/arm64/kvm/mmu.c             |  17 +++-
>   arch/arm64/kvm/rmi.c             | 164 +++++++++++++++++++++++++++++++
>   3 files changed, 183 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/arm64/include/asm/kvm_rmi.h b/arch/arm64/include/asm/kvm_rmi.h
> index 8d23d542bdd0..d23ec620195b 100644
> --- a/arch/arm64/include/asm/kvm_rmi.h
> +++ b/arch/arm64/include/asm/kvm_rmi.h
> @@ -58,6 +58,7 @@ enum realm_state {
>    * @state: The lifetime state machine for the realm
>    * @ia_bits: Number of valid Input Address bits in the IPA
>    * @start_level: Starting level of the Realm Translation Table
> + * @stage2_unmapped: The Realm's protected stage-2 mappings have been removed
>    */
>   struct realm {
>   	phys_addr_t rd_phys;
> @@ -72,12 +73,14 @@ struct realm {
>   	enum realm_state state;
>   	unsigned int ia_bits;
>   	int start_level;
> +	bool stage2_unmapped;
>   };
>   
>   u32 kvm_rmm_ipa_limit(void);
>   
>   int kvm_init_realm(struct kvm *kvm);
>   void kvm_destroy_realm(struct kvm *kvm);
> +void kvm_realm_unmap_stage2_all(struct kvm *kvm);
>   
>   enum kvm_gfn_range_filter;
>   
> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index 5e34555d4fa6..37adc20f0042 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c
> @@ -1149,9 +1149,24 @@ int kvm_init_stage2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu, unsigned long t
>   	return err;
>   }
>   
> +static void kvm_realm_uninit_stage2(struct kvm_s2_mmu *mmu)
> +{
> +	struct kvm *kvm = kvm_s2_mmu_to_kvm(mmu);
> +
> +	guard(mutex)(&kvm->arch.config_lock);
> +	if (kvm_realm_state(kvm) == REALM_STATE_NEW ||
> +	    kvm_realm_state(kvm) == REALM_STATE_ACTIVE) {
> +		kvm_set_realm_state(kvm, REALM_STATE_DYING);
> +		kvm_realm_unmap_stage2_all(kvm);
> +	}
> +}
> +

A question about the teardown flow here.

Could REALM_STATE_DEAD be handled in kvm_realm_uninit_stage2()?
If so, could the kvm_realm_unmap_stage2_all() call then be removed
from kvm_destroy_realm()?

Since kvm_destroy_realm() currently runs after kvm_uninit_stage2_mmu(),
I was wondering whether the additional unmap is needed for a specific
state.

>   void kvm_uninit_stage2_mmu(struct kvm *kvm)
>   {
> -	kvm_free_stage2_pgd(&kvm->arch.mmu);
> +	if (kvm_realm_is_created(kvm))
> +		kvm_realm_uninit_stage2(&kvm->arch.mmu);
> +	else
> +		kvm_free_stage2_pgd(&kvm->arch.mmu);
>   	kvm_mmu_free_memory_cache(&kvm->arch.mmu.split_page_cache);
>   }
>   
> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
> index ee16f5364b9a..f176ea9184d7 100644
> --- a/arch/arm64/kvm/rmi.c
> +++ b/arch/arm64/kvm/rmi.c
> @@ -102,6 +102,30 @@ static long realm_rtt_create(struct realm *realm,
>   	return rmi_rtt_create(realm->rd_phys, phys, addr, level);
>   }
>   
> +/*
> + * realm_rtt_destroy - Destroy an RTT at @level for @addr.
> + *
> + * Returns - Result of the RMI_RTT_DESTROY call, and:
> + * @rtt_granule:	RTT granule, if the RTT was destroyed.
> + * @next_addr:		IPA corresponding to the next possible valid entry we
> + *			can target
> + */
> +static long realm_rtt_destroy(struct realm *realm, unsigned long addr,
> +			      int level, phys_addr_t *rtt_granule,
> +			      unsigned long *next_addr)
> +{
> +	unsigned long out_rtt;
> +	long ret;
> +
> +	ret = rmi_rtt_destroy(realm->rd_phys, addr, level,
> +			      &out_rtt, next_addr);
> +
> +	if (ret == RMI_SUCCESS)
> +		*rtt_granule = out_rtt;
> +
> +	return ret;
> +}
> +
>   static int realm_create_rtt_levels(struct realm *realm,
>   				   unsigned long ipa,
>   				   int level,
> @@ -143,6 +167,125 @@ static int realm_create_rtt_levels(struct realm *realm,
>   	return ret;
>   }
>   
> +static int realm_destroy_rtt_level(struct realm *realm, int level,
> +				   unsigned long start, unsigned long end)
> +{
> +	ssize_t map_size;
> +	unsigned long addr, next_addr;
> +
> +	if (WARN_ON(level > KVM_PGTABLE_LAST_LEVEL))
> +		return -EINVAL;
> +
> +	map_size = kvm_granule_size(level - 1);
> +	if (WARN_ON(!IS_ALIGNED(start, map_size)))
> +		return -EINVAL;
> +
> +	for (addr = start; addr < end; addr = next_addr) {
> +		phys_addr_t rtt_granule;
> +		long ret;
> +		unsigned long align_addr = ALIGN(addr, map_size);
> +
> +		next_addr = ALIGN(addr + 1, map_size);
> +
> +		if (next_addr > end || align_addr != addr) {
> +			/*
> +			 * The target range is smaller than what this level
> +			 * covers, recurse deeper.
> +			 */
> +			ret = realm_destroy_rtt_level(realm,
> +						      level + 1,
> +						      addr,
> +						      min(next_addr, end));
> +			if (ret)
> +				return ret;
> +			continue;
> +		}
> +
> +		ret = realm_rtt_destroy(realm, addr, level,
> +					&rtt_granule, &next_addr);
> +		if (ret < 0)
> +			return ret;
> +
> +		switch (RMI_RESULT_STATUS(ret)) {
> +		case RMI_SUCCESS:
> +			free_rtt(rtt_granule);
> +			break;
> +		case RMI_ERROR_RTT:
> +			if (next_addr > addr) {
> +				/* Missing RTT, skip */
> +				break;
> +			}
> +			/*
> +			 * We destroy the RTT range for the full IPA
> +			 * space, after everything is unmapped. Also we
> +			 * descend down only if we cannot destroy a
> +			 * top level RTT. Thus RMM must be able to walk
> +			 * to the requested level. e.g., a block mapping
> +			 * exists at L1 or L2.
> +			 */
> +			if (WARN_ON(RMI_RESULT_DATA_LEVEL(ret) != level))
> +				return -EBUSY;
> +			if (WARN_ON(level == KVM_PGTABLE_LAST_LEVEL))
> +				return -EBUSY;
> +
> +			/*
> +			 * The table has active entries in it, recurse deeper
> +			 * and destroy the RTTs.
> +			 */
> +			next_addr = ALIGN(addr + 1, map_size);
> +			ret = realm_destroy_rtt_level(realm,
> +						      level + 1,
> +						      addr,
> +						      next_addr);
> +			if (ret)
> +				return ret;
> +			/*
> +			 * Now that the child RTTs are destroyed,
> +			 * retry at this level.
> +			 */
> +			next_addr = addr;
> +			break;
> +		default:
> +			WARN_ON(1);
> +			return -ENXIO;
> +		}
> +	}
> +
> +	return 0;
> +}
> +
> +static int realm_destroy_rtts(struct kvm *kvm)
> +{
> +	struct realm *realm = &kvm->arch.realm;
> +	unsigned int ia_bits = realm->ia_bits;
> +
> +	lockdep_assert_held(&kvm->arch.config_lock);
> +	if (WARN_ON_ONCE(!realm->stage2_unmapped))
> +		return -EINVAL;
> +
> +	/* Root RTTs remain until after the RD has been destroyed. */
> +	return realm_destroy_rtt_level(realm, realm->start_level + 1,
> +				       0, 1UL << ia_bits);
> +}
> +
> +void kvm_realm_unmap_stage2_all(struct kvm *kvm)
> +{
> +	struct realm *realm = &kvm->arch.realm;
> +
> +	lockdep_assert_held(&kvm->arch.config_lock);
> +
> +	if (realm->stage2_unmapped)
> +		return;
> +
> +	write_lock(&kvm->mmu_lock);
> +	kvm_realm_unmap_range_filter(kvm, 0,
> +				     BIT(realm->ia_bits - 1), true,
> +				     KVM_FILTER_PRIVATE);
> +	write_unlock(&kvm->mmu_lock);
> +
> +	realm->stage2_unmapped = true;
> +}
> +
>   static int realm_unmap_cache_topup(struct kvm *kvm,
>   				   struct kvm_mmu_memory_cache *mc,
>   				   unsigned int needed, bool *lock_dropped)
> @@ -352,14 +495,32 @@ void kvm_destroy_realm(struct kvm *kvm)
>   	struct realm *realm = &kvm->arch.realm;
>   	size_t pgd_size = kvm_pgtable_stage2_pgd_size(kvm->arch.mmu.vtcr);
>   
> +	/*
> +	 * Serialize final Realm destruction with Realm creation and stage-2 unmapping,
> +	 * which also access Realm state under config_lock.
> +	 */
> +	guard(mutex)(&kvm->arch.config_lock);
> +
>   	if (!kvm_realm_is_created(kvm))
>   		goto out_free_sro;
>   
>   	kvm_set_realm_state(kvm, REALM_STATE_DYING);
>   
> +	/*
> +	 * REALM_DESTROY requires the realm to be non-live: all RECs must have
> +	 * been destroyed and the root RTTs must be empty. Unmap protected IPAs
> +	 * and destroy any non-root RTTs before tearing down the RD. The root
> +	 * RTT pages are still owned by the RMM at this point, so keep the KVM
> +	 * pgtable alive until after REALM_DESTROY and undelegation.
> +	 */
> +	kvm_realm_unmap_stage2_all(kvm);
> +
>   	if (WARN_ON(rmi_realm_terminate(realm->rd_phys, realm->sro)))
>   		goto out_free_sro;
>   
> +	if (WARN_ON(realm_destroy_rtts(kvm)))
> +		goto out_free_sro;
> +
>   	if (WARN_ON(rmi_realm_destroy(realm->rd_phys, realm->sro)))
>   		goto out_free_sro;
>   	rmi_free_delegated_page(realm->rd_phys);
> @@ -370,6 +531,9 @@ void kvm_destroy_realm(struct kvm *kvm)
>   
>   	kvm_set_realm_state(kvm, REALM_STATE_DEAD);
>   
> +	/* Now that the realm is destroyed, free the entry-level RTTs. */
> +	kvm_free_stage2_pgd(&kvm->arch.mmu);
> +
>   out_free_sro:
>   	kfree(realm->sro);
>   	realm->sro = NULL;


Best Regards,
Lokanadha M R
