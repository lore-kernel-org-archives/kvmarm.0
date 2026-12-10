Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927692;
	b=PAco9JchNKSFMUChJHbvGJWqc/iKuUOcojjpyU9afxubngsvv0Vs7VzOJ2jAQqwoQKRQ
	 VVtxji9CcAYUaorH8Bcj1wzvtp0anDNutGFbFxZY2WQeZF8u4xmMfPsXvvd+WHk6xv3et
	 J6NXJU0G1gROV/tllnRXx9liPzel4sDDD9kTGq1xItp/bBpQYVG2CWmRuGRO7pnrcKafC
	 T/Vgd96SkG+rkVZhJcK6S6FAV7Pq8wBR0nxYZlQ78YgmixakJC0mhm4aaLZDcTdsgMAGO
	 ePVlGVSGT1NBjkfh+MFWa7AtwLtnVfy2gw7CfaOKFBSIlmtbaAwlMyZvco8SdXtq9Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927692;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hkuYToikHGz2JJNqUxRfYkyK1WPPTZKdsiir7c1MdY8=;
	b=SHreuJwsd0q3Q3/8tKFsMRF8I9OfIHCB69bZSnfBRF3NNcAKbJyY+LZmEdTSmKB+a7Va
	 VnQwOV0feZnyZgMv9gkQm3MSo10O2vWwn48Cszn6j0mC5tJaDeo6o8YfZUgUuGbh9oyJe
	 2Tf52r8MeAHZpCSKUeFWzBfNYLJiL+oBQ+mYTtpS703AMbzVWRaoclWnwIP93amxYJnfw
	 EQoSCz0lZJLGKyUiN6krAe+pdoSbpYdSQQIpnEcFk/QBnRCwQFoeh7ZbudPhGvgs5n+2E
	 z6USheXNnHdyzPxJprsTrbS3vcrt4M+OkqBXHMrpXWI+Xe3hE/uDOmjylm3VumERa8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gLz4atTb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A+StfJcF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CF76606A33B
	for <kvmarm@lists.linux.dev>; Thu, 10 Dec 2026 18:34:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CF76606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gLz4atTb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A+StfJcF
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAIQt901715442
	for <kvmarm@lists.linux.dev>; Thu, 10 Dec 2026 18:34:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hkuYToikHGz2JJNqUxRfYkyK1WPPTZKdsiir7c1MdY8=; b=gLz4atTbrZQafqU7
	PZZsEGYNRq+d0JdX54tZjJNtdWu5OrRvY34HS7f3D87ftb2Lin3lLy9s84fSrNFI
	N5WKO4hkdhClvbWs/ang4Sjolq1TP4B7JuySspYRe4e/rw3ypJtbBQqnYrdp8XEX
	jryZkeB9cPHwn0raVGiY/Rov9jatiTBFfebIBsrkyYRv2+dOCAiYVhWuA8yGRxLX
	UQlVuxjzfbBmWRLKeK6W/oI15VY03lgXPcwCWKjuEWKalyQpGDvwpwtFLAxWcXxv
	C2kRm125RjXHqWr9NEzOuWMUdWnD+4NUww3USeQVSOKggknd0TYMrVDsHJdvgEU3
	WNlB3A==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwcd9k8k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <kvmarm@lists.linux.dev>; Thu, 10 Dec 2026 18:34:50 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5fdc87a66so361357c88.1
        for <kvmarm@lists.linux.dev>; Thu, 10 Dec 2026 10:34:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796927690; x=1797532490; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=hkuYToikHGz2JJNqUxRfYkyK1WPPTZKdsiir7c1MdY8=;
        b=A+StfJcFkp1/BmtVaAlNddAvJdGlEL8AKJ/Goy2KIIviTfggwkzxHtmGTw0GlBdGBo
         gv/4mfXBEDvL/Mczde08MW2/03deV3QqFM8UiLYlaFeECWBoQBgg7Mw47uj57B7t1FBw
         1mzFAMnRiCzb+fZcIKg9VPMThR7N75QxzNc2jd5rlJ49ITGbd8u1xsNCvFZnRsqfeF2R
         er2JUHjxjpmJm67udaTqm8IcGDNASbAXEZu9gMpX3HkzbUJId7NjSpZW7IwsGkeBG/k6
         Wv7d4bRiBp7eAl0jiTT+rDtyc7BqP0CWksM2BT4AIvSzYrgfNDz6JlHRBmO98j6JsKNm
         /dSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796927690; x=1797532490;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hkuYToikHGz2JJNqUxRfYkyK1WPPTZKdsiir7c1MdY8=;
        b=z1NM8wEGZKjCCWjbe3JYovrrhbxaY25/vhniFoJsq+pwwLaUPW4R2F2Jx1to8TJrSH
         sChiVPCQrxBIGQP/kVENDTs1zrh11oyL1tRYWCz4qOipN6PqUB/sT7QFSYkMx7+oYpaw
         J84W9hVe1puKveN3+F4/GsdKcTNpUs7YYWtIbr1hdKoQTF3V6EFjIgdmqM2AJCOfC4Y3
         3lqrDV/B0nE72mKP+T1tWvj8NmSN6xqFG3P/kfq8mVuetC0fbopLz0tlOvn9k98FOb3/
         F81LMobF89Yszl3647Pv+kYnYyC5QUO9HATGftIcoNZvJiAnXH2kmbSw1kuqpuDWzBFY
         k4kg==
X-Forwarded-Encrypted: i=1; AL+hErGSBjKY02dxMllb0T4daBZo8Ry+q6GFdZjuk8rOICuKNqsP14oER4T2JrbXYpuWC5docyDxsr8=@lists.linux.dev
X-Gm-Message-State: APuU4Z8RrfrBOQc/QS2XzYvPVpnuw63A4j927UpCVTCveWL447Xyb+wR
	SGx33PHb4p/UCZCUa10vDxQO+Z0KkjzJHBUaBgRedV7u98ekF5CrgJHqbyRPHVeViW8tkWnpWVl
	xI8wleMyNtJ4XEzkHPK5/3sNXGMI/xTmDNB07aEFDP7T10Am6zlA9I3JUWW8=
X-Gm-Gg: AZFdTZfawrvFfqm6veXc7p9JBzkOf81caCFlekVLIljBsj2IUzVv78Eb2lGA8ssmAn/
	//LV8xAtPJ5Tump5pr0kzFpna0EKZJ/hTh20atOEZcWv8fdddRyWBuWjv4r5xPaUiPjKc6SBqNX
	veKQZ7t3GaS2LZbs750DHWcDVt8bbukX3XPk65DbL02H+NkJLERM6safsyRObFnQwYa7NGlVLQw
	6kf9+s7s7S9kjfGAzrMfaifZImJ0aOdEgcMuu/DIkwg4toRP0JzXSZzjGdeG3UdQcv2WEb/8GOI
	Z2NA3QOrFe2h09ySyQOER8wegXqzyMwyZ6WovMEDtmFhC/+eCuaBveYMqa6Jx0DpcNSNWcU4BIe
	OsLbA2SYzQL+PNeSEDTsti3f+QTYnFDnkCTnhxPaEd4f067nP9GI2kpfJO+g6dSvSD9hpaDgFEg
	==
X-Received: by 2002:a05:701b:2313:b0:1b5:7351:955f with SMTP id a92af1059eb24-1b614f00aa8mr307236c88.27.1796927689570;
        Thu, 10 Dec 2026 10:34:49 -0800 (PST)
X-Received: by 2002:a05:701b:2313:b0:1b5:7351:955f with SMTP id a92af1059eb24-1b614f00aa8mr307192c88.27.1796927688938;
        Thu, 10 Dec 2026 10:34:48 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b6156ee636sm321101c88.5.2026.12.10.10.34.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:34:48 -0800 (PST)
Date: Thu, 10 Dec 2026 10:34:44 -0800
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
Subject: Re: [PATCH v7 06/11] KVM: arm64: CCA: Destroy RTTs
Message-ID: <20261210103444.00001634@oss.qualcomm.com>
In-Reply-To: <20261210110722.31693-7-steven.price@arm.com>
References: <20261210110722.31693-1-steven.price@arm.com>
	<20261210110722.31693-7-steven.price@arm.com>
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
X-Proofpoint-GUID: 2ImkXVSI2NXR5FLyTaCAWOHzqoy0zpiu
X-Authority-Analysis: v=2.4 cv=EvpHPicA c=1 sm=1 tr=0 ts=6b1af0ca cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=ErGfUNjkPwPtru9cnNkA:9 a=CjuIK1q_8ugA:10
 a=Fk4IpSoW4aLDllm1B1p-:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MyBTYWx0ZWRfXzevru4ybfIJo
 6fM3YWrTrLRzRbcxSdsx3bPAJ4ELHLWaDS0WXDvBh5JeyYykvF1e6KelEumQHNRcKjeOFq2Mc9r
 sI/aDdPWHj++Pq+MXON0hbtI2UyDdds=
X-Proofpoint-ORIG-GUID: 2ImkXVSI2NXR5FLyTaCAWOHzqoy0zpiu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MyBTYWx0ZWRfXw01M0ZV/zD+H
 qCwduyIY32upUW0QX9Xao0Ux5TfLMMq+ouFrfT0Nl7pKuUtrQ+4SAHG8ZDNDmlqjXSA54O+8Ixn
 O6mMWy5regzC2G6wxes2zXMpRNAQvkoHypPkp3x347VtDYzyZbCkn6JVLWPT5VE7NzmXeZTiMc4
 Ph1CdcmbaLG7t7usKw1yx72MVcpkzygX/ZY9V/Fb09dNkmesvOZGbVMcyrPDTw4Pw5Q1KIbmdH1
 cxcE+vG2OEbpLBB1mtbVg+GV8qOoTHPFS6P4oK94hKUxjqzQuKpMwkKY/kG9CcAMh2ZeXYpIxrZ
 xjAaW3o0pWdRx1dQloN4WtL4Nw5tIaGBxaCC1/827lTrVeL2ENtPhcahMw4ILk7lkwNjcdRhlFz
 VraYFCmue9ODCLWrjI+y2Rmcg5Xt3M8s2XBRtldbU1bCwFqC7/zX82dG5aZ5hDtW803qtGWJcm4
 pgLUE/5CPLltBGZGJMA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501 phishscore=0
 impostorscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100073

On Thu, 10 Dec 2026 11:07:16 +0000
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

> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
> index 1f83b8390b28..94ecdef07509 100644
> --- a/arch/arm64/kvm/rmi.c
> +++ b/arch/arm64/kvm/rmi.c

> +static int realm_destroy_rtt_level(struct realm *realm, int level,
> +				   unsigned long start, unsigned long end)
> +{
> +	ssize_t map_size;
> +	unsigned long next_addr;
> +
> +	if (WARN_ON(level > KVM_PGTABLE_LAST_LEVEL))
> +		return -EINVAL;
> +
> +	map_size = kvm_granule_size(level - 1);
> +	if (WARN_ON(!IS_ALIGNED(start, map_size)))
> +		return -EINVAL;
> +
> +	for (unsigned long addr = start; addr < end; addr = next_addr) {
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
> +			ret = realm_destroy_rtt_level(realm, level + 1, addr,
> +						      min(next_addr, end));
> +			if (ret)
> +				return ret;
> +			if (next_addr >= end)
> +				break;

Now I see the change I asked for (particularly the = part that hadn't occured
to me and only applies in an even more subtle corner case) I'm more convinced
by your point on v6 that it isn't necessary.  So if you are doing another
version and prefer to drop it then that is fine with me.

Either way
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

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

