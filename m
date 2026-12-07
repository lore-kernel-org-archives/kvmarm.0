Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668711;
	b=lzXu2kqwJL0qaPjrj1QvW1pDyRNYJLMO8Zphqf+LZoD6aNHcotY0C/DhcmlMXkT+tJ9X
	 6FVjRy/5KMDv38OM1kocKl/VXuEaPac68VO7OHOPI69BmI92pJ7nenmdm2KicpP6Lka5s
	 j00VEZyuzij1HYjAfBtaXzNL36M6VmsYG2SED7JHOf9+KazDzmKAY6nlQWc5HZra408Pw
	 kUD+wuzCA1IDYPathh2l+GZdxc/Z1zHY+3rSF1kN+c3Xf3OEAzFpXx+w27QU44bEOfYHL
	 m6nU83XN8YCRx7aCyIciZka7cIUQVdQpBzXsQhSi4LGziEpp3ZgbZhHtkq0cq0dQOow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668711;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=eMhDRj82R3O8oMr11l9ffoSWnnv6jK29IU6Xshmsk+g=;
	b=vRQ/ngAxAWYnxtljuq/KHDJeNbl7EXttJsqFmIHKkWaZTangrQIrC4Ta1v0SNoelB3Sa
	 eiTSdna6QXnqZXC7L0mo+rnsWGSraVtCcD/KYoskQdN9OJaQnsalbKcobr+HbBv40y5A8
	 RdKx3aLDQUFZZd1EdjBRP+n8AlBJPsoDMZTOb9Zgs8W+WcSfoGF7mUHNIYfVmo1qujVWR
	 3LrZA9VvIjFptIxWle6vTDgsI6oHdScDTBANhwhBJv2eGqFaQsvXDUTf8oVQreotuEVbn
	 H2QDIq19uLNmnccQo3kJA6X7VEC7OH1i3oGejgY5VtnvP2tyRu9KnB4gBPjulNX3n0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ATp8jvOZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fzDr9D3a;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ECC4606A336
	for <kvmarm@lists.linux.dev>; Mon,  7 Dec 2026 18:38:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ECC4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ATp8jvOZ;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fzDr9D3a
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GV8ZV2338020
	for <kvmarm@lists.linux.dev>; Mon, 7 Dec 2026 18:38:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eMhDRj82R3O8oMr11l9ffoSWnnv6jK29IU6Xshmsk+g=; b=ATp8jvOZQyZhpOvP
	1ouf8fhZbehzyZd+5vXynDpq6YnnnBl8lUrhhPi2R3cP+rZ8ZOvH9eWZtkUB+G66
	mq3acjXK8xMOj/8sNx5TQmOK6dYth2JYMVCJdJ278LgSZOlKCwWt6GxHP5UJX65x
	+9995BHIAW+8PdNyekEPul87c9DW1Ea6GRMxG833DRjNj9IWI2E//QysF/Tay+fA
	AJFUU0aH43fGUhM3aNn5guIfdGK/cTLS8ioEJqRheJHIBg+GKptqCPvU4eXgild5
	HuXi8GTl6qr9g9LyRhFWCLdIftMpv3b2sxnUgU2HqEIUw8wK8YNXvjnwBk9w8rJs
	1RPjHA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqsj6kw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <kvmarm@lists.linux.dev>; Mon, 07 Dec 2026 18:38:29 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso3241269a91.1
        for <kvmarm@lists.linux.dev>; Mon, 07 Dec 2026 10:38:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796668709; x=1797273509; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=eMhDRj82R3O8oMr11l9ffoSWnnv6jK29IU6Xshmsk+g=;
        b=fzDr9D3at21tRTthOx7dGefY8dGI1ubnhQxPRQ7tXG2z82dhVLC4dhe5LKymJaFHJ6
         izkD3lJgKP7/7+ppmoPRTYGwfHlVpaOD9464zeqN1j525bOdYSrcbKMR8X/9o7IjT6Wp
         wIy2Qj9YcJ3Pg50B9VqOmxNRWIYnWANXkbk1HH+Ht5S3CoC89TpMKP4aBYQ6e/5J65KQ
         b9rz9CDB4OqwzvmyJ7JMeREBXOIJqmqA71G790UqrMD0lEJ67fRr8OsFk0dTg6E0SgW9
         y7z3EZ3GX+yW6c/lV/GsNcy6yL3XJYFiJuf3yYG+Bs+GtO7hYQUIwVOlcYU71ctdlguQ
         Bonw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668709; x=1797273509;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eMhDRj82R3O8oMr11l9ffoSWnnv6jK29IU6Xshmsk+g=;
        b=aWTITL1QwMFsSjefxPAvxlJ6/ZYTRyge5Z1LIIh0pYjbG+qxmqn1ZJKw/pVQFTOjkq
         EhCvcsVjZUHUHLiCNjduVN+zd+hgyktAyqtDqvREMY3Ka6Zw7QbCWI6diDUZQ63htWzD
         0l/frT3kydCRzHl+Bk8eb+giULWSFvdS5xxQKzOFjD9QzxDorNdGJSXfyJ5SDyMykkrV
         SkIueTu/OMQK0dF2OIRrwtF6Kto5rYXnJ8hQH+spA4VdWn9eeOFi0txQzLfpB7XcmqTq
         yx/j2C9dxakuhRQqq9imD+NljV4QZhUDGj1rV+1BIeXZp0nEwpGXzqMmN3njBWvmtqe3
         dY4w==
X-Forwarded-Encrypted: i=1; AL+hErFyuTyweod69qvdsYTAb0vHGaP33HPewf1agu8Hfzh51Awcmdo9NBne2KD7HeBog4V4aN/CJMY=@lists.linux.dev
X-Gm-Message-State: AB4q+uHPruoNi+foSipRz9CtLTI3gFARJ/sA8ETSAM29tcoQD3uxOdDy
	md+CCSAUEM7SrSMledipHsgTAkOF3pi9zeEGvVsFFPtFKpwQ2tRifRpBP4OEOqGLX2rhkaGQ+kU
	pOZB0l8fqqwDaq7NSRjQj2yS7jBCEfRvdDEK6yF1PmSO2XRuJCzbkmfRF1CI=
X-Gm-Gg: AZFdTZcON76YtAp7fEpuZ0n7jcoCVplWwftpn7In+Xg0ZR0fHK15EHtQ8Zw/s146WRF
	2QY2X+oyWFlaqc37W+D8onVMCJ3C9YwSCqSIG1KnulZjBSW915sB5YhS21S07eEKtqBGwR47gzJ
	9/062yDAhGXoNpijN5y9vHpFwQvJS8ZOF+kdFLZS0FkepDj+x5Cuyr30tToVBlrXD4jRkK3FNRt
	7aveJ07zjjLbh7kkGQuViWFUVLc4+lEH5bkIaOwMVIy8XLdIiZ+7xfQenqJY1g9uhAmoU2pf9iU
	tYz9MMfq7i3tfYgtKZyFNPHam9iKa2MxEMLxZZIsvVnnso863ON4EpLigPQzx5cT9sTldKQQCZL
	nf8+1PwXg6eBVD6MSXIFM4BupsEzzmFT+rL6LDTm+konlPslbMT4NOp/V8a9GiobbdBzs8X7k
X-Received: by 2002:a17:90a:d607:b0:3a6:f1d2:57f3 with SMTP id 98e67ed59e1d1-3b5e064a30dmr9652444a91.58.1796668708447;
        Mon, 07 Dec 2026 10:38:28 -0800 (PST)
X-Received: by 2002:a17:90a:d607:b0:3a6:f1d2:57f3 with SMTP id 98e67ed59e1d1-3b5e064a30dmr9652399a91.58.1796668707790;
        Mon, 07 Dec 2026 10:38:27 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd044bbsm443316a91.1.2026.12.07.10.38.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:38:27 -0800 (PST)
Date: Mon, 7 Dec 2026 10:38:22 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev,
        Catalin Marinas
 <catalin.marinas@arm.com>,
        Marc Zyngier <maz@kernel.org>, Will Deacon
 <will@kernel.org>,
        James Morse <james.morse@arm.com>,
        Oliver Upton
 <oliver.upton@linux.dev>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Zenghui Yu <yuzenghui@huawei.com>,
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
 <enju.kohei@fujitsu.com>
Subject: Re: [PATCH v6 05/11] KVM: arm64: CCA: Add Realm RTT mapping and
 invalidation helpers
Message-ID: <20261207103822.000047da@oss.qualcomm.com>
In-Reply-To: <20261204115725.45272-6-steven.price@arm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
	<20261204115725.45272-6-steven.price@arm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2NCBTYWx0ZWRfX5cKZF4pqsFvq
 Nq5RlMps8OKz/OH0ypuOmecebQAFCsjgj+b9vnCEWqDY4H7TJgsjwgxtyOqWMLEU7a3ke1Gha94
 8Y4pohnMxi1fVKKLv8U5m7DkZ5qzglg=
X-Authority-Analysis: v=2.4 cv=SJfXx+vH c=1 sm=1 tr=0 ts=6b16fd25 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=MiJlxzab_nicHLfaxw8A:9 a=CjuIK1q_8ugA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-ORIG-GUID: rBzKY-tKc-E32qVtACP3rUeglXDfziaq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2NCBTYWx0ZWRfX/IWx0WrHKEVp
 Qa3LAgTM8kPeQZ+um7+b2x0XLNa+nIpeSWhZkzpiaAQhnq9E/7HC72bQCuAi3Cxa0qdwAvxRY79
 uQs6otiQTtqmIjWIzCfzeFcN0W9Fb5GczzO0I5MA2BNIH3r0ieFfK/SZkk4QnB2r7x6Gqnm0tfz
 mki/BHoxr+ucW5lshCkX/fdh4nPqNY0qr6qidE4qcBQggiJTiRH3zlO4HH8LrLugfhvJiqeTPGN
 pf3TAYMIIyxyHXIHo/1BiKlokPKjNhN02dYCdJ13MqVpUfE4nLrgthmpoH05oKCbyD3TbUJMIRL
 OeYbwMBL9P5mAPMPmLErxVWJUMGMhwqYxBpg2FCpAGfXZ+uFKblPd37WfAciDebBHwW2oJq72eG
 y2BD3L3FhxRY8QvAW1XNvN8ulNKj4wyQ2X8QfKXqxZSPUVRZsaS/u2X3H7ZC/e14Qe09Hxm+G7k
 PVO+aEZEPQcPR19vR6g==
X-Proofpoint-GUID: rBzKY-tKc-E32qVtACP3rUeglXDfziaq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070064

On Fri,  4 Dec 2026 11:57:12 +0000
Steven Price <steven.price@arm.com> wrote:

> Add the RMI RTT creation and unmap helpers needed by CCA Realm stage-2
> memory operations. REC exit handling and guest requested RIPAS changes
> follow in the vCPU series.
> 
> Signed-off-by: Steven Price <steven.price@arm.com>

A few code style suggestions inline.  It's in a pretty good state, but if
you are respinning anyway, then some of these would give ever so slightly
easier to read code.

With or without it is good enough I think.

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>


> 
> ---
> Changes since v5:
> - Move RTT destruction into the following patch so creation and
>   invalidation helpers precede teardown. Allow private unmap to top up
>   its cache after dropping mmu_lock, then retry the RTT walk.
> 
> Changes since v4:
> - Drop RTT folding during unmap.
> - Avoid cache topups during shared unmap; use atomic RTT splits and
>   fall back to unmapping the whole block if a split fails.
> 
> Changes since v3:
> - Use the VTCR-derived Realm start level for RTT operations.
> 
> Changes since v2:
> - Use a local MMU cache during notifier invalidation, handle
>   failed RTT splits, and validate RMI levels and cache state.
> 
> Changes since v1:
> - Rework RTT creation and folding around missing or existing RTTs.
>   Use a shared RMI block-size helper and handle alignment, partial
>   progress and errors in range operations.
> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
> index 6a8bff1d8d46..ee16f5364b9a 100644
> --- a/arch/arm64/kvm/rmi.c
> +++ b/arch/arm64/kvm/rmi.c


> +
> +static int realm_create_rtt_levels(struct realm *realm,
> +				   unsigned long ipa,
> +				   int level,
> +				   int max_level,
> +				   struct kvm_mmu_memory_cache *mc)

This code is a little random on argument wrapping. Might be worth deciding
on a style and sticking to it a little more closely.
Trivial though so up to you whether to bother.

> +{
> +	long ret = 0;
> +	phys_addr_t rtt = PHYS_ADDR_MAX;
> +
> +	while (level++ < max_level) {
> +		if (rtt == PHYS_ADDR_MAX)
> +			rtt = alloc_rtt(mc);
> +		if (rtt == PHYS_ADDR_MAX)
> +			return -ENOMEM;
> +
> +		ret = realm_rtt_create(realm, ipa, level, rtt);
> +		if (ret < 0)
> +			break;
> +
> +		if (RMI_RESULT_STATUS(ret) == RMI_ERROR_RTT &&
> +		    RMI_RESULT_DATA_LEVEL(ret) == level - 1) {
> +			/* The RTT already exists, reuse the granule at the next level. */
> +			ret = 0;

I'd be tempted to do this slightly differently to avoid the 'I'm fine reset the error code'
that is going on here. With an extra return code variable for the one that is
a long rather than an int.

		result = realm_rtt_create(realm, ipa, level, rtt);
		if (result < 0) {
			ret = result;
			break;
		}

		if (RMI_RESULT_STATUS(ret) == RMI_ERROR_RTT &&
		    RMI_RESULT_DATA_LEVEL(ret) == level - 1) {
			/* The RTT already exists, reuse the granule at the next level. */
			continue;
		}

		

		
> +			continue;
> +		}
> +
> +		if (ret) {
> +			WARN(1, "Failed to create RTT at level %d: %ld\n",
> +			     level, ret);
> +			ret = -ENXIO;
> +			break;
> +		}
> +		rtt = PHYS_ADDR_MAX;
> +	}
> +
> +	if (rtt != PHYS_ADDR_MAX)
> +		free_rtt(rtt);
> +
> +	return ret;
> +}
> +
> +static int realm_unmap_cache_topup(struct kvm *kvm,
> +				   struct kvm_mmu_memory_cache *mc,
> +				   unsigned int needed, bool *lock_dropped)
> +{
> +	int ret;
> +
> +	*lock_dropped = false;

Why not set that in the if?   Maybe this code gets modified later and
this makes more sense, but right now it seems like confining it
to path where we return with it set to this would be cleaner.

> +	if (kvm_mmu_memory_cache_nr_free_objects(mc) >= needed)
> +		return 0;
> +
> +	lockdep_assert_held_write(&kvm->mmu_lock);
> +	write_unlock(&kvm->mmu_lock);
> +	ret = __kvm_mmu_topup_memory_cache(mc, KVM_PGTABLE_LAST_LEVEL, needed);
> +	write_lock(&kvm->mmu_lock);
> +
> +	*lock_dropped = true;
> +	return ret;
> +}
> +
> +static void realm_unmap_shared_range(struct kvm *kvm,
> +				     unsigned long start,
> +				     unsigned long end,
> +				     bool may_block,
> +				     struct kvm_mmu_memory_cache *mc)
> +{
> +	struct realm *realm = &kvm->arch.realm;
> +	unsigned long rd = realm->rd_phys;
> +	unsigned long next_addr, addr;
> +	unsigned long shared_bit = BIT(realm->ia_bits - 1);
> +
> +	if (start >= end)
> +		return;
> +
> +	/*
> +	 * Callers may pass either an IPA range or its shared alias. Add the
> +	 * shared bit only for the former. Use addition so an exclusive end at
> +	 * shared_bit advances to the end of the IPA space.
> +	 */
> +	if (start < shared_bit) {
> +		start += shared_bit;
> +		end += shared_bit;
> +	}
> +
> +	for (addr = start; addr < end; addr = next_addr) {
> +		long ret;
> +
> +		ret = rmi_rtt_unprot_unmap(rd, addr, end, RMI_ADDR_TYPE_NONE,

Similar comment on rd not adding much to the one below.

> +					   0, &next_addr, NULL, NULL);
> +		if (WARN_ON(ret < 0))
> +			return;
> +
> +		switch (RMI_RESULT_STATUS(ret)) {
> +		case RMI_SUCCESS:
> +			break;
> +		case RMI_ERROR_RTT: {
> +			int err_level = RMI_RESULT_DATA_LEVEL(ret);
> +			int level = find_map_level(realm, addr, end);
> +
> +			if (WARN_ON(err_level < realm->start_level ||
> +				    err_level > KVM_PGTABLE_LAST_LEVEL))
> +				return;
> +
> +			if (err_level >= level) {
> +				/* Nothing present, so skip */
> +				next_addr = ALIGN(addr + 1,
> +						  kvm_granule_size(err_level));
> +				break;
> +			}
> +
> +			ret = realm_create_rtt_levels(realm, addr, err_level,
> +						      level, mc);
> +			if (!ret) {

Possibly similar comment to below, though in this case what is good and what
is bad is less obvious. I'd still keep to handling the function call failed
out of line pattern though.

> +				/* Retry with the RTT levels in place. */
> +				next_addr = addr;
> +				break;
> +			}
> +			WARN_ON(ret != -ENOMEM);
> +
> +			/* Splitting failed; unmap the entire existing block. */
> +			next_addr = ALIGN_DOWN(addr, kvm_granule_size(err_level));
> +			end = max(end, next_addr + kvm_granule_size(err_level));
> +			break;
> +		}
> +		default:
> +			WARN_ON(1);
> +			return;
> +		}
> +
> +		if (may_block)
> +			cond_resched_rwlock_write(&kvm->mmu_lock);
> +	}
> +}
> +
> +static void realm_unmap_private_range(struct kvm *kvm,
> +				      unsigned long start,
> +				      unsigned long end,
> +				      bool may_block,
> +				      struct kvm_mmu_memory_cache *mc)
> +{
> +	struct realm *realm = &kvm->arch.realm;
> +	unsigned long rd = realm->rd_phys;
> +	unsigned long next_addr, addr;
> +	bool try_topup = may_block;
> +	long ret;
> +
> +	for (addr = start; addr < end; addr = next_addr) {

Given kernel is starting to move with the times you could do

	for (unsigned long addr = start; addr < end; addr = next_addr) {

to make the loop variable scope explicit.
Doesn't buy you that much in this particular case so up to you.

> +		unsigned long out_range;
> +		unsigned long flags = RMI_ADDR_TYPE_SINGLE;
> +		/* TODO: Optimise using RMI_ADDR_TYPE_LIST */
> +
> +		ret = rmi_rtt_data_unmap(rd, addr, end, flags, 0,
> +					 &next_addr, &out_range, NULL);
Maybe it changes in later patches, but if not I'd do

		ret = rmi_rtt_data_unmap(realm->rd_phys, addr, end, flags, 0,

as the local variable rd isn't adding much.  Not important though.

> +		if (WARN_ON(ret < 0))
> +			return;
> +
> +		switch (RMI_RESULT_STATUS(ret)) {
> +		case RMI_SUCCESS:
> +			ret = undelegate_range_desc(out_range);
> +			if (WARN_ON(ret))
> +				return;
> +			break;
> +		case RMI_ERROR_RTT: {
> +			int err_level = RMI_RESULT_DATA_LEVEL(ret);
> +			int level = find_map_level(realm, addr, end);
> +
> +			if (WARN_ON(err_level < realm->start_level ||
> +				    err_level > KVM_PGTABLE_LAST_LEVEL))
> +				return;
> +
> +			if (err_level >= level) {
> +				/* Nothing present, so skip this RTT entry. */
> +				next_addr = ALIGN(addr + 1,
> +						  kvm_granule_size(err_level));

It is new code, if the relevant maintainers aren't fussy I'd go a bit longer to
have code like this on one line.  Trivial though so up to you.

> +				break;
> +			}
> +
> +			if (try_topup) {
> +				bool lock_dropped;
> +
> +				if (realm_unmap_cache_topup(kvm, mc,
> +							    level - err_level,
> +							    &lock_dropped))
> +					try_topup = false;
> +				if (lock_dropped) {
> +					/* Retry the RTT walk with mmu_lock held. */
> +					next_addr = addr;
> +					break;
> +				}
> +			}
> +
> +			ret = realm_create_rtt_levels(realm, addr, err_level,
> +						      level, mc);
> +			if (!ret) {

Whilst I can see you did this for line length, I'd have just gone long and kept
the good path inline and bad path out of line. Mixing if (ret) and if (!ret)
adds some to the review complexity a tiny bit.

			if (ret) {
				/* A failed split cannot leave the backing pages mapped. */
				KVM_BUG_ON(1, kvm);
				next_addr = ALIGN_DOWN(addr, kvm_granule_size(err_level));
				end = max(end, next_addr + kvm_granule_size(err_level));
				break;
			}

			next_addr = addr;
			break;

> +				next_addr = addr;
> +				break;
> +			}
> +
> +			/* A failed split cannot leave the backing pages mapped. */
> +			KVM_BUG_ON(1, kvm);
> +			next_addr = ALIGN_DOWN(addr, kvm_granule_size(err_level));
> +			end = max(end, next_addr + kvm_granule_size(err_level));
> +			break;
> +		}
> +		default:
> +			WARN_ON(1);
> +			return;
> +		}
> +
> +		if (may_block)
> +			cond_resched_rwlock_write(&kvm->mmu_lock);
> +	}
> +}

> diff --git a/drivers/firmware/arm_rmm/rmi.c b/drivers/firmware/arm_rmm/rmi.c
> index 77255a90e0a6..a9f42c9a4f79 100644
> --- a/drivers/firmware/arm_rmm/rmi.c
> +++ b/drivers/firmware/arm_rmm/rmi.c
> @@ -11,7 +11,6 @@
>  #include <linux/slab.h>
>  
>  #include <asm/memory.h>
> -#include <asm/pgtable-hwdef.h>
>  
>  /* RMM v2.0 defines RmiFeatureRegister0 to RmiFeatureRegister4. */
>  static unsigned long rmi_feat_reg_cache[5] __ro_after_init;
> @@ -183,15 +182,6 @@ int rmi_free_delegated_page(phys_addr_t phys)
>  }
>  EXPORT_SYMBOL_GPL(rmi_free_delegated_page);
>  
> -/*
> - * Convert the RmiAddrBlockSize to actual size. This is used in RmiDonateReq
> - * and RmiAddrRangeDesc*.
> - */
> -static unsigned long rmi_addr_block_size_to_bytes(unsigned long block_size_fld)
> -{
> -	return BIT(ARM64_HW_PGTABLE_LEVEL_SHIFT(3 - block_size_fld));
> -}

I suppose it doesn't matter that much as it's small but I'd have
preferred code move in a separate patch from more substantial changes.
I know not everyone agrees with that approach to splitting patches though
and its not my bit of the tree to be fussy about this!

> -
>  /*
>   * free_addr_range: Free memory described by the address range entry, which may
>   *		    be partially consumed by RMM.
> diff --git a/include/linux/arm-rmi-cmds.h b/include/linux/arm-rmi-cmds.h
> index a84e50ac851c..1a885f1017df 100644
> --- a/include/linux/arm-rmi-cmds.h
> +++ b/include/linux/arm-rmi-cmds.h
> @@ -13,8 +13,16 @@
>  #include <linux/string.h>
>  #include <linux/types.h>
>  
> +#include <asm/pgtable-hwdef.h>
> +
>  #define RMI_MAX_ADDR_LIST	256
>  
> +/* Convert the block size used by RmiDonateReq and RmiAddrRangeDesc. */
> +static inline unsigned long rmi_addr_block_size_to_bytes(unsigned long block_size)
> +{
> +	return BIT(ARM64_HW_PGTABLE_LEVEL_SHIFT(3 - block_size));
> +}
> +
>  struct rmi_sro_state {
>  	struct arm_smccc_1_2_regs regs;
>  	int addr_count;

