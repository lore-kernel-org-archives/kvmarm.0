Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665404;
	b=sMlFG7n03XLWu2lhxLglb7E5GHPugYTebhoesMYWn7WNwVIHUvTYxJotkcFqBdJAed65
	 PlTS/oVQYP9osY3Q0cIvEn4RSeWNC73isyGDUJFuFMSCQ1HAVZIN7mcHpI+czrXLjpUOm
	 SUpo6ky8yeAmYmKZyLLyVdo112yhLkoItqnT22+p06PnDHxWxStjcBF2KNH7ySkx/v2wE
	 uyrrNPscEEAxC8K5H1PnQwuXw6QF4cXKxrRkEUmym+2/jE+USJuHjh0JwuYe2BcFurxL0
	 AZis+tYrnt5JBYb2DfugSZVeDphvFMYQ+nn3yvRelznkS31j8+EsabEeoeiCq6/TSTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665404;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AfTd8jxpDMwfBWhKI2zChsbtyoWbZpjTxTl9VIkvbZk=;
	b=ih2dilol+MQtSQrbOjhF8n58JOCcPCC3F8F0WPtZNsgQEwzbu9zlx+SeDNS/+iCVjjh0
	 xtWMBZpljI+IVB/902ljzje8SKi+4Ch+t3LhaffZXsniVMO2wHuOuv5c3Y9+QGHD6164o
	 ciQ4gsXT9Mxy1xXfyRYS8D/RSngkG/zEG84N/oqIBFMSMOQk8YF/NYXdX8CKcQ5H0k1oj
	 snBqAF9/LtCJPxJfOWnPIRdILHvzVSSQHCux44r2ORLde1tMsKnrZv/3zZhFWeBWMukX2
	 t7SlSdHTE9lTh/t6r4yYSl02EWmRxjAb2oSplBaqjF0NG8O5nnaV94etm2pyBddmnvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KgUdczsR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fDQwy2br;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFD2B606A333
	for <kvmarm@lists.linux.dev>; Mon,  7 Dec 2026 17:43:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFD2B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KgUdczsR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fDQwy2br
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GVv0l887499
	for <kvmarm@lists.linux.dev>; Mon, 7 Dec 2026 17:43:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AfTd8jxpDMwfBWhKI2zChsbtyoWbZpjTxTl9VIkvbZk=; b=KgUdczsRABA589fm
	UeP2OWr2LQep9aNTuEO/6lkxpOnnYt3d8bCYK2LVTdcxS6MjiVmYyPcXGZ1wlTN4
	/yOeyMukmoUpr1vcQ8REOdGVwG7PLr1y7ltDrOZiePEReHEC6Ut6UkqS3AsGk1Kk
	NLM0uLS1Wl0uPqZrW6grPKGSlNP5kOy7PKXWcYKT5J4VBO0ngjQN4+cqXOpcaOLy
	7FsxVO4Xp2FwgR921+6trNvCRULm6g9wM/NXGrPvvDUqovpIEILh9NZLq0xG9vI/
	NGRAvNCA6mgmo6WiiMf3qTIJqI8qcX48NlG/C6sTAZcwZ/2kXl33HTh5LWwE6kJ1
	DcGqNw==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdst8j6ty-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <kvmarm@lists.linux.dev>; Mon, 07 Dec 2026 17:43:22 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5fa8e99so10367590c88.1
        for <kvmarm@lists.linux.dev>; Mon, 07 Dec 2026 09:43:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796665402; x=1797270202; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=AfTd8jxpDMwfBWhKI2zChsbtyoWbZpjTxTl9VIkvbZk=;
        b=fDQwy2brXdPRLXlZThRHxf9YCgs/tNgVfyzpkrSmVupKHqfv0UPoNdfgrT6dRob+q+
         8UPF33yaDfUvLDbW1oAaRF/iemGcY/nLLQ/IPaWxK5nIRIH9232N5A3IHysUTgrC5cJX
         MyYMs4DmeJBe3jlPGX2ZxaRYct5QI0gwXUP8Nd6xzIWA66tVwc2qN47eQXfrABrxmc/J
         V1zdzCZFmBHGIgBpdhYzyRUDrqImk69vaKDYUze7Y09AigFddCPdhuJVDtRA7yvxppr9
         mLfzIjqGDxOuY2i09d1rvW6DyoJ/sfu2I9H5MpmGu0yFr204nz2244Ct1khLdgHtK2vq
         zgzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796665402; x=1797270202;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AfTd8jxpDMwfBWhKI2zChsbtyoWbZpjTxTl9VIkvbZk=;
        b=j14jbltcj5eo47e92/qAU1ccefq1GxQKpZTi/yF/j+recN+1hUjfWVTQZkhIgN/mTI
         027utYq+1VY5q4TRrmmCDbm/2t77EUlWbjndrMAI6z3uL60OJyhjgvPX4tbblBEHowzw
         jG6bCWPO61E/dcW+W9DnbO3lnRq69qTBjrV8JvJsG9oh/pz621FnoeYEHiN1G5b7ZC1H
         TvrUFrEgOBKc55u5CXrqmi7pm0FhMekmSjJUyDBsrL32NGk9XinewDxJ2XFpambyhyRu
         +Bp4i3wCrCbmaayYAaVMjqhJ4azmomb/ZAgxDmhTeQqrVfpIRBfJSBmuGRfso/qTH77O
         DQXA==
X-Forwarded-Encrypted: i=1; AL+hErHKU/Q17sX4VBbf8zqc6FZyjKcQjW805bKAaHUuJtKDHuQEbfqdppXufoP50Ofh1lzAumCQUyg=@lists.linux.dev
X-Gm-Message-State: APuU4Z/0EWL42fE9ZpgJrloId78/Q6nWflOdLRNugPGwUIzFIm1YyMKf
	4knjZN3XrW3Lx0HE6ovju1rd2eBcl3UfsqLi6hDpqbMi0G0FejgVxtfx6Ojd6jpphUrpHjWH1G+
	Qt6vjNIbZCtKJ9gkiQIY3Xu5uNsQeFggj3TxU4JlMPjYXIKnp/zgmtF47SU0=
X-Gm-Gg: AZFdTZdzAC2mYTcIVcbrr/Ex3AKMTIxYKrh6Q1FnwGeplUOuOOL/gZFBTX7o7kHOTSA
	Yfp+KsXKtEP6woQXwYu+N1DdtJPFIMSLY7Q3SpUclG/7F9Yfpu1xLoiw5+nw8Sp2hlH8CSNWcrm
	4adttjctLLpnDPgvZREqvPIApQ+1H9FdTu8d/l1PiKzYz1nuVOVlpIdT9So/ED6AKxdS3ssrT7X
	y0Xav86qZpR0wgw0+lXLvi3D6WYnNpH08FJV2v+BdxYTjONScyGy8mBWiBEotYe8k/jY8VUCz8B
	9ecrn3xN/NZIpWBiQqfeFYSQsL/QtDO2+i3FtX6DUHHbQ2Xve+yQ2/Tui3W/9ts3wwHqZrdHMpR
	PxVKTC+JcH2h20OsOqO7zQPN5t3RBVnFsLh12V+HuJcdaJxdf9Yr30gj4n56qVw7GH8pGEGFy
X-Received: by 2002:a05:7022:6628:b0:14d:cb67:afc4 with SMTP id a92af1059eb24-1b5d71249d2mr19647567c88.41.1796665402046;
        Mon, 07 Dec 2026 09:43:22 -0800 (PST)
X-Received: by 2002:a05:7022:6628:b0:14d:cb67:afc4 with SMTP id a92af1059eb24-1b5d71249d2mr19647511c88.41.1796665401492;
        Mon, 07 Dec 2026 09:43:21 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d64706d3sm36399474c88.13.2026.12.07.09.43.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:43:21 -0800 (PST)
Date: Mon, 7 Dec 2026 09:43:17 -0800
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
Subject: Re: [PATCH v6 02/11] KVM: arm64: Pass range filter to
 stage2_unmap_range
Message-ID: <20261207094317.0000472c@oss.qualcomm.com>
In-Reply-To: <20261204115725.45272-3-steven.price@arm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
	<20261204115725.45272-3-steven.price@arm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2MCBTYWx0ZWRfX39VtOWr6UI4n
 iK8HfA9G+ufsspXlQ12KiqsEHlrW0SpCn79SA59b4X6S2yMMp7v2GkKkgeer2wZzYA16srG9CYT
 tWjmyB9Am4+u9Rp/ggbAUjq+w/xXKUQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2MCBTYWx0ZWRfX2QJAMFbqQVIe
 HUix+AQZdJauzgQQm/YDTvx80RVyquLquBmDEbeaA699wUyj1cuB4SUCpvgdX4VMRe1cxbIb0Ga
 6Z3at0xviI3q2wwqn0A099QNylj5JKhvT7xd6AB4O2EgUszqNgBcAUIvgPGfZZIAznlYBHPzC4R
 Fbp29mjZq0JFR5Q0iATB2sZp3I+6W4TPgiK5hAQf9rqt/sXa0Ar64aSogymcO+wZXL1YHSqJbR9
 MD5g4HfMrJgYPqvEim2HX2dVlqyC5Ms5MOIpAuh44AgInIyd46yUddelD4RKLDXlf5cWXwnlKZv
 01YDi7KFvBQkiINXs2dejrAau3rq5cJI7+68Howpqwnj7SntWKn7EETKWaQ3jUscNrs4Cxaxrlz
 dBcd92aR12q2a7/wDjqrkb6VzeoVAaDeXi4z1/US4liCzJiql1nIXiLdhAsoEXALtaFQth1aq/m
 InkDhqQpTXAXpz5eLjQ==
X-Proofpoint-GUID: YdPhJdUg6dEHVbuuv8RbbEA60FMXmBhk
X-Authority-Analysis: v=2.4 cv=Mt/HeGae c=1 sm=1 tr=0 ts=6b16f03a cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=EVoZ0LkqcxtRmrcllzEA:9 a=CjuIK1q_8ugA:10
 a=Fk4IpSoW4aLDllm1B1p-:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-ORIG-GUID: YdPhJdUg6dEHVbuuv8RbbEA60FMXmBhk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 bulkscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070060

On Fri,  4 Dec 2026 11:57:09 +0000
Steven Price <steven.price@arm.com> wrote:

> From: Suzuki K Poulose <suzuki.poulose@arm.com>
> 
> With the introduction of private memory support, we need to
> handle invalidation requests with filters for a given type.
> Pass the range filter down to the stage-2 unmap operation.

Very short commit message wrap. Convention is somewhere near 75 chars
(some go for 72, but not 60!)

Personally I always find the boolean operations on enum values passed
as parameters ugly but it is valid C and used a bit in the kernel so
I guess one more case isn't too bad.

Meh, not my code to maintain, so I'm not that fussed.

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

> 
> Signed-off-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> Signed-off-by: Steven Price <steven.price@arm.com>
> Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
> ---
>  arch/arm64/include/asm/kvm_host.h |  4 +++-
>  arch/arm64/kvm/mmu.c              | 31 +++++++++++++++++++++++--------
>  2 files changed, 26 insertions(+), 9 deletions(-)
> 
> diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
> index 8438251e1d1b..9d6258b213d1 100644
> --- a/arch/arm64/include/asm/kvm_host.h
> +++ b/arch/arm64/include/asm/kvm_host.h
> @@ -233,6 +233,7 @@ struct kvm_vcpu_ops {
>  };
>  
>  struct kvm_gfn_range;
> +enum kvm_gfn_range_filter;
>  struct kvm_s2_fault_desc;
>  
>  struct kvm_vm_s2_ops {
> @@ -243,7 +244,8 @@ struct kvm_vm_s2_ops {
>  					  u64 nr_pages);
>  	void (*vm_stage2_unmap_range)(struct kvm_s2_mmu *mmu,
>  				      phys_addr_t start, u64 size,
> -				      bool may_block);
> +				      bool may_block,
> +				      enum kvm_gfn_range_filter filter);
>  	int (*vm_mem_abort)(const struct kvm_s2_fault_desc *s2fd);
>  };
>  
> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index 7ebc8959d6fd..1c72c7a622b3 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c
> @@ -324,7 +324,8 @@ static int kvm_pgtable_stage2_unmap_tracked(struct kvm_pgtable *pgt,
>  
>  static void kvm_vm_stage2_unmap_range(struct kvm_s2_mmu *mmu,
>  				      phys_addr_t start,
> -				      u64 size, bool may_block)
> +				      u64 size, bool may_block,
> +				      enum kvm_gfn_range_filter filter)
>  {
>  	struct kvm *kvm = kvm_s2_mmu_to_kvm(mmu);
>  	int (*fn)(struct kvm_pgtable *, u64, u64);
> @@ -339,14 +340,16 @@ static void kvm_vm_stage2_unmap_range(struct kvm_s2_mmu *mmu,
>  
>  static void pkvm_stage2_unmap_range(struct kvm_s2_mmu *mmu,
>  				    phys_addr_t start,
> -				    u64 size, bool may_block)
> +				    u64 size, bool may_block,
> +				    enum kvm_gfn_range_filter filter)
>  {
>  	WARN_ON(stage2_apply_range(mmu, start, start + size,
>  				   pkvm_pgtable_stage2_unmap, may_block));
>  }
>  
>  static void no_stage2_unmap_range(struct kvm_s2_mmu *mmu,
> -				  phys_addr_t start, u64 size, bool may_block)
> +				  phys_addr_t start, u64 size, bool may_block,
> +				  enum kvm_gfn_range_filter filter)
>  {
>  }
>  
> @@ -388,25 +391,36 @@ static int kvm_pgtable_stage2_unmap_tracked(struct kvm_pgtable *pgt, u64 addr, u
>  }
>  
>  /**
> - * kvm_stage2_unmap_range -- Clear stage2 page table entries to unmap a range
> + * kvm_stage2_unmap_range_filter -- Clear stage2 page table entries to unmap a
> + * range
>   * @mmu:   The KVM stage-2 MMU pointer
>   * @start: The intermediate physical base address of the range to unmap
>   * @size:  The size of the area to unmap
>   * @may_block: Whether or not we are permitted to block
> + * @filter: Filter for the ipa range (private and/or shared)
>   *
>   * Clear a range of stage-2 mappings, lowering the various ref-counts.  Must
>   * be called while holding mmu_lock otherwise another faulting VCPU may
>   * come in and mess with things behind our backs.
>   */
> -void kvm_stage2_unmap_range(struct kvm_s2_mmu *mmu, phys_addr_t start,
> -			    u64 size, bool may_block)
> +static void kvm_stage2_unmap_range_filter(struct kvm_s2_mmu *mmu, phys_addr_t start,
> +					  u64 size, bool may_block,
> +					  enum kvm_gfn_range_filter filter)
>  {
>  	struct kvm *kvm = kvm_s2_mmu_to_kvm(mmu);
>  
>  	lockdep_assert_held_write(&kvm->mmu_lock);
>  	WARN_ON(size & ~PAGE_MASK);
>  
> -	kvm->arch.vm_s2_ops->vm_stage2_unmap_range(mmu, start, size, may_block);
> +	kvm->arch.vm_s2_ops->vm_stage2_unmap_range(mmu, start, size,
> +						   may_block, filter);
> +}
> +
> +void kvm_stage2_unmap_range(struct kvm_s2_mmu *mmu, phys_addr_t start,
> +			    u64 size, bool may_block)
> +{
> +	kvm_stage2_unmap_range_filter(mmu, start, size, may_block,
> +				      KVM_FILTER_PRIVATE | KVM_FILTER_SHARED);
>  }
>  
>  void kvm_stage2_flush_range(struct kvm_s2_mmu *mmu, phys_addr_t addr, phys_addr_t end)
> @@ -2597,7 +2611,8 @@ bool kvm_unmap_gfn_range(struct kvm *kvm, struct kvm_gfn_range *range)
>  	if (!kvm->arch.mmu.pgt)
>  		return false;
>  
> -	kvm_stage2_unmap_range(&kvm->arch.mmu, gpa, size, may_block);
> +	kvm_stage2_unmap_range_filter(&kvm->arch.mmu, gpa, size, may_block,
> +				      range->attr_filter);
>  	kvm_nested_unmap_cipa_range(kvm, gpa, size, may_block);
>  
>  	return false;

