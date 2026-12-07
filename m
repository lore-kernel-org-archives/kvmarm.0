Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670247;
	b=OKXS9IY5525RNBXKgVPHsxltnfN7WFakPxDhofAjRyVKqrQhZe1Xt3qoI15X/DcHWDI1
	 URyFrE92iBHUv88iQxSq1dNg1kB7Vb7h43FICpH+jo8n2bbRreECyHMVqwtwkiTByhHz5
	 zXUcBZogJu0Ns7GFIayhZOlp65La+bkNWmH7EW8VMykGNaaJBGGlzl4UQ68imcIL/FkJp
	 B6J3eTYZOQ1sTl74DrXutCvVXttmOsmd5yrYfKHPq3RvkGK7xaIHDUkhyRqIv7Yw/99dH
	 O95oPsi1EDaAGWLXGwKcm/8LL8Wrq0G0muARpbr1c2LQ9LEPvQ5zptKoUA6T8A6U3ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670247;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=juLm9/hIHDs433KVyAL/OsiqvQiOAk1m3vcxNWY5H0E=;
	b=4aHrrwEYMcwXriUbMpnYD2BtzMvnUSo9MHR6i1wJdyNTkD56Gg0edUp7qGdQbn4QdGHF
	 ObaBCxBOA2ptngLocDIJezw/WRyqLjIk10wao6OitQJaAvW2dSfOtu2kLJdhlqsD1NBHg
	 IIFA0BIvcybKf7pfpin0hRgwtzvpg7oSOgHiofM0ilUvHVfAxiix/RkorZH/ogUbe2omS
	 7JhRQx5bhb6WYF9eOGg12I1qXijmxLFtIYycA2Q6EL/gVgFnW0lyU+8Ijh9G+bDPov92o
	 D0aot6uSvrjZBZ3o+R+/7/Wy3hNIFszMguZFLSy3FoK6DLAg/Am6XvFjqnrsLylWNug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ORbrqkd0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hIy3BDUL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5A3C606A32F
	for <kvmarm@lists.linux.dev>; Mon,  7 Dec 2026 19:04:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5A3C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ORbrqkd0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hIy3BDUL
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7J0jUn2673567
	for <kvmarm@lists.linux.dev>; Mon, 7 Dec 2026 19:04:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	juLm9/hIHDs433KVyAL/OsiqvQiOAk1m3vcxNWY5H0E=; b=ORbrqkd0GVQbxGXg
	2PMwxxfJOY7/jDPVS06E2Cca26QO6tSS8BD31TsVtT3Av0K85W219VjZ0IMb0D9I
	hiGa/IBOmcF8y6DAROlLQ/123mLk6WdxTYhDQpfK8dtesKOHouwxrtbtWK9fdyKD
	9qoJAdDyNa2XNIs6uwf/ilb2gY5ffonDAhyqzvxvQXoI/4Mqr+4/Q7DY8nNQMwql
	xubIhhhQmjaCeOFgxHZTHR1GpQvIAACd3cI0Ig4Fre1Me4dmEDOGh5D5JqDd2DC4
	7EawjkTUIki7to3URVJLYx4aHV9XmtFJMWsAKC0/su9dDgX0pemMNnhCFDiMEoFU
	Wnl4HA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqsja9a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <kvmarm@lists.linux.dev>; Mon, 07 Dec 2026 19:04:05 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f17334f36fso35306505ad.3
        for <kvmarm@lists.linux.dev>; Mon, 07 Dec 2026 11:04:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796670245; x=1797275045; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=juLm9/hIHDs433KVyAL/OsiqvQiOAk1m3vcxNWY5H0E=;
        b=hIy3BDULPlol7hBNvUruSLntV54R5gDmnDCuGcrHSbkD7igp8Xtmm4OwvF6IvdL39n
         LDch588Hj9b1BgaMt63R98/nKISWsuXInKYT4zN5T2tjrVJpC5tBM/7v5QxkYOXTVveJ
         nnk08FaZkp2o4MRGBDMoVxE41OpsRwHpernPY0ZUcRSzATBtiAdXroE49KyBDWbqxzYm
         Wpp+yYtbjFCFvuUxTmZVwKHL7e5/uXraGYnuAdUHD3j6u/xJkicVtHqe5DXTkqxbnx22
         0sXSrNzVUvAznY174PoRWJx4rCn5qmsNFG+IkEtq+gAERk4Mw306fgO9DokpJJoi5hPy
         V6hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670245; x=1797275045;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=juLm9/hIHDs433KVyAL/OsiqvQiOAk1m3vcxNWY5H0E=;
        b=lEU8KhieIkGKEyPmu6VghIwlVOc1vfFWKPJiKSCLe0dytWjazeYMQmjWz3fNB+iW5k
         HwK2n3GxboVQsslA3F1YK7t+Fcis0/P8Fwe/DhhHm8GbYlYhg9GBVFZ4b9CruLYaQibP
         SmKOGteYlf58fH0Dv5HaoVerrJNkxQOZfzmt7f46TLYF5gvtlve7gwQx3XN429pV1EOG
         jS0j+WLE6qHQH3Ru58Gq/E2YrJh5YJwk1NYW4BMlWloeCxXg0nKZIgQW1aZR3siY2scc
         MdBdNtCmAKdBPubztHg+87GQvI1pR8/gMColUyoueHPjvVQGer57R4ui7AEEPL0VmzBU
         NQlA==
X-Forwarded-Encrypted: i=1; AL+hErFFzbsyUB7qNAiLcBvWfOonRTQJtrUeirGAbd1sQezHqN0XOBxOs6JNXNPShZ6utHCjFH4sXrA=@lists.linux.dev
X-Gm-Message-State: AB4q+uEVZYhH7PfkjRzESZ/blYhdHbolqLOmhV6RR9G5fK3rfxy/zkIc
	Hn31smTM6A4BboMtBPamHqiddGoUkz4HkeGxYk48gL9PCMJVzLQKmAqjhlwZ3+usVcWPJHbwPj/
	+J2ssRSbA6WOyxIc9dolhsgDwoZUwp2o//BrA2B2QkYF8yg1tgsPH1e+fKU0=
X-Gm-Gg: AZFdTZd3YPvfKbzdlZEXsGyTlyEdji0LnRIbxzykj0sMlmarNjgZ0o9gEMnJNmzfv+d
	OgcfphujlHtSrGceWNZdXgXPQSJPdakj0c2YKG7lWTF/XK0fF+HTwB46MHjzhw71rhjgIGKR6qe
	s2lwBA4dFONUN8gs449s6WwufKDXcsmgA0ro0lk03di7DrLdP+7AdSSPe9UVF2r8gO6IXcubWVl
	3ptIp69kiEDGnEBuVHZXcON1ONpw3yGHsHs/9wiJ5PC5IjgMUWmqOjXLZcgh/AX82WTLWNnbOBD
	XGO+iw3Pio5jFVx8d5b5DF/jWa6LhiWeTvC9b9MIfwHDxMyHfDP0h3MR968NMTT1geBkg6wi2IE
	UyOruPIIVLb74NDIiw+Dn19sKx2ApfkPlPY3+5K3l4Il5IHMrn37quO6t6G0ykJRJp5re3F3V
X-Received: by 2002:a17:902:e541:b0:2f1:9311:2da0 with SMTP id d9443c01a7336-2f1ba1a5ceamr102507135ad.65.1796670245138;
        Mon, 07 Dec 2026 11:04:05 -0800 (PST)
X-Received: by 2002:a17:902:e541:b0:2f1:9311:2da0 with SMTP id d9443c01a7336-2f1ba1a5ceamr102506575ad.65.1796670244390;
        Mon, 07 Dec 2026 11:04:04 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c609sm54856515ad.34.2026.12.07.11.04.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:04:03 -0800 (PST)
Date: Mon, 7 Dec 2026 11:03:58 -0800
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
Subject: Re: [PATCH v6 06/11] KVM: arm64: CCA: Destroy RTTs
Message-ID: <20261207110358.00003dbf@oss.qualcomm.com>
In-Reply-To: <20261204115725.45272-7-steven.price@arm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
	<20261204115725.45272-7-steven.price@arm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2NSBTYWx0ZWRfX2w23ULrxGKcT
 f17MOmARfoig4K1CC09jaVSBfYcEIJs82U0xj8Dv3qpGXmTvU0SakflLZVdQz9voWiU6yKg4B2M
 JG21CChT/vpjYOrd3Jo1reMWkFnGHjk=
X-Authority-Analysis: v=2.4 cv=SJfXx+vH c=1 sm=1 tr=0 ts=6b170325 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=7CQSdrXTAAAA:8 a=N_T-k97jLl5lk9PFsgIA:9 a=CjuIK1q_8ugA:10
 a=GvdueXVYPmCkWapjIL-Q:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-ORIG-GUID: gsJ8xJWYmIg3GA8x9PtwAmvUtKNFhif-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2NSBTYWx0ZWRfX8xIdLUkpijC2
 1P2k48dXvKZdPkofuf9UeTpFBAs3XBJgf9mJHG38Os2UGZJj2YuW7GViuQIx9zrqmlTSsuHr4Xo
 kwAUxdyraVXnmcGvo/LLpvmXgCUG9UbbsSKXMuzcA6l02vOyvlIrM8qoQ2K2/eSFTsvTwsu1gHi
 ibF7ShpB66AIlj82gm1yuyqrB7jtcK19xeQahmH6ay2otVH/0ugNw+e8CwYwK7LiyD/CDClI5ec
 vwAeLIlAt/UQdbkCr+pEsSnk3yS6an4KNnlbNpEPgKeuNONIkoES/PD8SalliupGSz0ACu9VJVd
 kR0rgc0VHTy5NL/FLwMoigmUnM39TxwDPR6W5desz/JIZQt/Bd6AgIJ2rByZ7s+7/vwDL2OqizS
 6f2svY8o8JWYYuiVIjishtCK8WV7BElqHFutdPA5aF/4np5rMv8+Wx0d9RmNoddebHcIwnGjia9
 rfnbm9jqYV4ieiX7jTw==
X-Proofpoint-GUID: gsJ8xJWYmIg3GA8x9PtwAmvUtKNFhif-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070065

On Fri,  4 Dec 2026 11:57:13 +0000
Steven Price <steven.price@arm.com> wrote:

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

One of the corner cases below took more reasoning out than I think
it needs to.  Maybe for that unaligned last chunk an early exit
would be better than iterating off the end and relying on the final
call being a noop.

More than possible I'm missing something though!

> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
> index ee16f5364b9a..f176ea9184d7 100644
> --- a/arch/arm64/kvm/rmi.c
> +++ b/arch/arm64/kvm/rmi.c

> +
>  static int realm_create_rtt_levels(struct realm *realm,
>  				   unsigned long ipa,
>  				   int level,
> @@ -143,6 +167,125 @@ static int realm_create_rtt_levels(struct realm *realm,
>  	return ret;
>  }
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

As previous up to you but you could do

	for (unsigned long addr = start;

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

I'm a little confused by this path. If next_addr > end is the reason we entered
here we destroy the next level, then when we continue here we set
addr = next_addr and there for come here again but this time addr is past end
as well which seems odd. Maybe if this is that end (rather than the start of
the loop where align_addr != addr applies) a break is appropriate?

I assume is functionally fine as is because that extra realm_destroy_rtt_level()
call will just be a noop.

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

wrap to 80 chars.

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

wrap to 80 chars.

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

You've used BIT() for this elsewhere. Why a bare shift for this one?


> +}


