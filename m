Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670419;
	b=0c648EZy92ZVlfHnl4IbI966HXUh/YJFmjhlF+nQGaMMjQ0PfZELtoW72nLyEMp0nWiY
	 Lknf8q/Z1Gp0AvYxTgFfOd+uhI6dwphcRyaOJQ6DxmSg1C1/KryC/Po7ZkOlhkBWidv5D
	 dIS1dbruZnY3Q1yntTRgzym+GFn5xSWDojrHJ6Wp4a54HKVw0EoJqxbPsL8ZBBXclaBKl
	 d5QC3BR07gEyQurUgD7K9PJ4Ddx3vyjXDvn1PI0Wp2ZOs4QeMra2R5TugI3BnKUCeMCcV
	 U5hZeF8BggOG2D+WBvN2ov5oYTqjsGVseJMQyRXKlG7ht4/4zVXTyWu7RJsKofG/8ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670419;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IryHuzKN76+3QDgmEdrrG2BMR3u49jRXcQmyU8Jyj1I=;
	b=5iLt9mIteAZQCCuf3gHl5CUw1nXUZ5p6X+vWmtoKVF31GbnkGaD1QkpzKz3+qOCsj1Bn
	 X8aSr7RyULe6pTHl1igSDrR/SNuU41R9qNyt51K4xSzOf0y/ZVVtvAOtFxXRrRIwQ4t0q
	 dCD2bd5TvhRBNqfhgB+sxtquVrEnb0I5hhjB3vlVOSC/1xFJRotD23vjVbg1MXKjROzCe
	 znfel2K/56fvADk1CR1QxKa2DOBdvjEgj3YCOvWdaptF3ZgCr2/iNNs+A/6KqEYQvLd03
	 yMqLkSjv4HxLCOKUc8bEQ+WScpJ7/HGkJJmEWwq4LsZg3iFFlcGreeFBYXRDiKt7iIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FK8HIKot;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PRmQ1GX3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57446606A32D
	for <kvmarm@lists.linux.dev>; Mon,  7 Dec 2026 19:06:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57446606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FK8HIKot;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PRmQ1GX3
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7J0M4R740885
	for <kvmarm@lists.linux.dev>; Mon, 7 Dec 2026 19:06:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IryHuzKN76+3QDgmEdrrG2BMR3u49jRXcQmyU8Jyj1I=; b=FK8HIKot/nmLFqLJ
	uGScMIT/aRGd9/xCK3C3Ex0MWH73dyCI5Gt/Eyc/kRUX8Aa+zw1EuVP/Jyx+U4P2
	CtaCIOOxmRBBNGSRgMb4KxOj2N1Cn285VZW7J1EEQOhYP7IxbsXUaujtbTP09nvW
	cthoCKnM7/nHPT1p+mE5KmP68f1SvRoGYARBmXcY3Um/AsfrhPSVxq/uLK6fB0zj
	1PujyQoARRN8jyrIsmCHExeZrqbxQK4vGXZyuG/x1xl79CAYnDjPIJebeA1YLYaW
	MlFgsOsVRxEcYppjrPQpIbcccNC0/W3qwalqzs7Zi5FfM/guZTT6bw9KdePrhXsr
	mM5D1g==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduewa4ug-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <kvmarm@lists.linux.dev>; Mon, 07 Dec 2026 19:06:57 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e2f375c58cso548405b3a.0
        for <kvmarm@lists.linux.dev>; Mon, 07 Dec 2026 11:06:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796670417; x=1797275217; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=IryHuzKN76+3QDgmEdrrG2BMR3u49jRXcQmyU8Jyj1I=;
        b=PRmQ1GX3mQ+Mh0e725fFatzLbBFNTYVM96XEqSOS7NWBQ96ctp0lNqgJ3uUk4P/6jp
         dw79jBm43aTiPRhkfxiD51o+sBwj+K7hR6Tka9Ove6yKLFH03OJtVOXxaIcvHKS7GZIM
         nLs0y1ST/eRjEtC3WfbswovROmsX9amS95sxNqs49s/mNDOLHEDSomGPjM1V0Wpm9UBZ
         T+hxdF8y69o9t0yMr/OhTa/Bc2G2wDxpxQqOBsv8lTON9N7ltw+H4DGOABuSnOSEvTqj
         QD5RW/pWNXlV4DxygpvbA+ZBpFxXeDQmb5pFGyNrQAH3iqea4BWW96W3zl1L9ZZxfquM
         a4tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670417; x=1797275217;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IryHuzKN76+3QDgmEdrrG2BMR3u49jRXcQmyU8Jyj1I=;
        b=0aEqQzkyHqISjM2bdRPqyI60/Hk14pJz4281+ViUMnEg7IfnRbMpOP0BOiW5SJan03
         esIU9++MJPGflHaY1ApL/7fm7yMYb5SbrBlwr6Ln56KPFRHZQUF9O4/akMt6TAG/RueL
         aozK/o/UODbD9BeWwYxxK5aU/qcXOkN+7dEg02iFlHYJ+l/kjedKP2dnEiQ9r7sxBQKC
         c9aDOLIjCSMgCSed/W9OaSRyQ7QwyvSmd9L/68tfGNROq4eRbHo53pOwbhX7jkjPwdHU
         EPpgoUWLEao9tzofT1D2PZ6FKoOM36NddCBYpgBlGrWhhXgDnPIesXzJEztyZtBYQ0b1
         PqSg==
X-Forwarded-Encrypted: i=1; AL+hErHvaia6biUE1k7gcAFPsRVZ6cl/zxeMn2zX8ZY1rCAWWRdgWJWPhABaVbZhBaIj13EV9J9ogBQ=@lists.linux.dev
X-Gm-Message-State: APuU4Z9X8FGz5GcoFddnI8lppbQF1Ymt2FA0P1NL964X9zYPm7hqSK7Z
	oQCy/I2mNyD8/hYq6+Rn/ZmwHSg1rN0W7OXU+2ntjcWn2SJeJIUHIPddR2SksKTUHrQwqiMqhFe
	8WPGPIw0Ws/0R0Qlp7o+uG/ngauEbVzAPgoHHyI+4kOJ2iFbi7x2l0XDzBNo=
X-Gm-Gg: AZFdTZef7rJ+tHDXM4ukdDAub5XsStYwNUIXPr54pg4nao+CO/ewafmwGu9BOg2dw1G
	Qq3CgUCFV85+DC/jBY5rfWG989qhYHR5tJNO4GSx9imNELUgFxspbiIuP1RUB6nwkjzJzdgCDJV
	c0c5YClPARzTmeuAjvOdkjx39JpZQkQTkPHraowsiOWbtJxIAlnrsZPrS+hZKjg6/kNGySpffwK
	1se7rTmrnmjD1jFSZFEX2yuSFvzGvrFCSi1qJunKMa4UKHfJ31HMTey5DhcM7lvoLX1AXIIH1a3
	hSMgcBV2gugZLwQpDoOie59nVK+Boq9n+gFvN4X5vPHKNjPHThrC1FTk6Oz25TqIDAgkaZg+ip0
	NrledRN8uZKJi2bcD6xn53Qfvn5FCSAJc6DikFYzzMgz6D8Pp+vrV6hMhaTlDo65ys8crWmfp
X-Received: by 2002:a05:6a00:4488:b0:8b6:5a07:7768 with SMTP id d2e1a72fcca58-8de2d819f7bmr9094062b3a.21.1796670416766;
        Mon, 07 Dec 2026 11:06:56 -0800 (PST)
X-Received: by 2002:a05:6a00:4488:b0:8b6:5a07:7768 with SMTP id d2e1a72fcca58-8de2d819f7bmr9094030b3a.21.1796670416325;
        Mon, 07 Dec 2026 11:06:56 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de12db32besm6655589b3a.34.2026.12.07.11.06.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:06:56 -0800 (PST)
Date: Mon, 7 Dec 2026 11:06:43 -0800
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
Subject: Re: [PATCH v6 08/11] KVM: arm64: CCA: Advertise private memory
 support for Realms
Message-ID: <20261207110643.000058e7@oss.qualcomm.com>
In-Reply-To: <20261204115725.45272-9-steven.price@arm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
	<20261204115725.45272-9-steven.price@arm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2NiBTYWx0ZWRfX9suw446V30SO
 rR44GHOOjXuihQ+l22DRGdzqe9UjY2loYGASCAJfZ+YNXV8UGQLN93vKzdgJeVmt1m0AnaBvs4V
 JsTDsIBXUhp4ylguM6lssxhOSl9p5WXilF8HimnS3oUGa3Hb9GRGe4wiatYy9cunzra7yVvSOh+
 qcRpQy4f3c4e6wU5GjbLHjbMHUD8EsGx7yWAZ8OUot3bJEUJ4B53olVLuP3BrJQEZMQsoi1l4uA
 x8ohtO2e4koELPrOHN8gpMb+3g0oJgKlaUtNRdPDTIU1bXRbKyp+p+BPRKB2uYRSfFvXAWivMQv
 8oBiezrjAn2w0V7BhA+fS5ZDB1Fkw2zLm5Savv2yQVjohmWcOBNq+nLDWyhVl41CsHEgPsdlLok
 h2Z+bpIJ3ILtdpWTQIwgP130zyRuKXOUjMw6zpt5jz0WZsbOWpoPAp7CJv3O7oae4XYU/jgpoq1
 Hie6HpnxlB1lnBErpkQ==
X-Proofpoint-ORIG-GUID: fRkOhM2svgngsStUbNQCn0ZGTU5_UvzW
X-Proofpoint-GUID: fRkOhM2svgngsStUbNQCn0ZGTU5_UvzW
X-Authority-Analysis: v=2.4 cv=EYhd0/mC c=1 sm=1 tr=0 ts=6b1703d1 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=2Y22e6xi06-A1RESWDQA:9 a=CjuIK1q_8ugA:10
 a=zc0IvFSfCIW2DFIPzwfm:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2NiBTYWx0ZWRfX4VHsDek9Vu24
 OSB6+U6ddlbcBi8bkrpfNg1C9OKnKI4Yj5q5d3d2jfVU4TvCIWpeUrSN/+62hhOMCCcRfsAD26K
 5OJSkAatA5Eti9dsmJzedKPvAi6UcZc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 priorityscore=1501 adultscore=0 impostorscore=0
 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070066

On Fri,  4 Dec 2026 11:57:15 +0000
Steven Price <steven.price@arm.com> wrote:

> Define kvm_arch_has_private_mem() so generic KVM recognizes Realm VMs as
> supporting private memory. This also enables gmem_in_place_conversion
> for arm64. Guest_memfd slots are therefore marked gmem-only even for
> non-Realm VMs, but non-Realm private-memory requests fail the VM check.
> 
> Signed-off-by: Steven Price <steven.price@arm.com>
> Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
FWIW given it is so trivial!
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
