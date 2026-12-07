Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665739;
	b=ISK0KdzQHuV3ogE+G1Eajg/Q/vYW8htdg+9kB/OUqRMEGopsywZdWJM7MWqOPVYDGbsN
	 5DYpjo+UTDwVHPMSNroKitj0quRs2UkIglCqo05IV6THzYGEV/x8RhVGib0d8Ni53POmj
	 YZXsSJ7pREOuDRzu0ywRdS5Vuu8TzrM5l3Epw6fcXmkkyaw2DMusMqB5sJFBdoZ/NW2/Z
	 WfiPKNGYH2qidbWVDwFuOSsG71c8gTAdRvziKHdjM+y0PDjm8h3aYlLG4Va3TAGoGbFRF
	 mrHQZNi5WvhtzhzGhmoZB2yEUg4MTwpWBrwosCHBVLh2yMA4/LowsrZ1LEBS7GjRoTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665739;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8vkKxS8/Z/m6RWwc6XRBmOi4flkG8sHiFxl02EG2+VM=;
	b=IzR351nE7m0zIr00uW5I5nYDFbG5/cOKYpkSzNkfWXh6cTyQGltF+COQlwdMbF3PeYwk
	 rYBrv+p8RYhmtHLrFIfKMh1GOvog4Ir1NTiUQ/LJw1JMKbFheYS3Ou/SKUiGQGmnrMvTs
	 PxO0VhFANo0aSlngEXj6ylheFGNYmuTES2AJrmpii7w29Bk7CArNEcizQa2YTbcgADE9l
	 gA5iM2Exko6a0OuhdVmXI8p9QvTrkOKGeygDGoMbXr6wuhdjNIdscGDzapJcU3WYGCgVR
	 JEcWtzedXuiK/9pZJtrF76WMdM2EPFNM3pGMyeWEnXBf3w97d36UTcZ/EaXXl/WrXjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E3zHSQPw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hhqXqBZy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E2A7606A32F
	for <kvmarm@lists.linux.dev>; Mon,  7 Dec 2026 17:48:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E2A7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E3zHSQPw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hhqXqBZy
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GVTTf062436
	for <kvmarm@lists.linux.dev>; Mon, 7 Dec 2026 17:48:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8vkKxS8/Z/m6RWwc6XRBmOi4flkG8sHiFxl02EG2+VM=; b=E3zHSQPw7R27L1VG
	x+++mTvNuONo012TCIMsH0OvTkh+MjSTQmFjn9qbYKcNRmDNkiSBMIHPv+qfZn6n
	dyl+krukd7yHCaXGguWyULCzVhrOqhqKH2J6nBZM3HX7p2YjU4ocfIgIAHUBeqbu
	0/gvAKaXgQj50Y9wpiwa2GpmiZ4O9kZO7qAaN3Gk0Jn3yMJJfD979EOwEZ8bpdV7
	W1gbbo89FltX0OOdnqE0JChBZoG2WZqO9ICcELiQVzm/z7/SZZTJSZyv308HkxIG
	hzBxM3NNW3TldX2bfdgB37vfRgv2wuJ8Aj57r4GwBynDwn/De5Vz9tZbInfgy0sv
	0unScg==
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdunh1unp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <kvmarm@lists.linux.dev>; Mon, 07 Dec 2026 17:48:58 +0000 (GMT)
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-862ad1e3959so2390058a34.2
        for <kvmarm@lists.linux.dev>; Mon, 07 Dec 2026 09:48:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796665737; x=1797270537; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=8vkKxS8/Z/m6RWwc6XRBmOi4flkG8sHiFxl02EG2+VM=;
        b=hhqXqBZyismud0tAf70f3YREShdrgglVWgGgSKvvUP5Oc3CmC/38KnAQkXK+IV0raz
         hFEPYCRRGEZ++DJ5EUMzMjsVPhTk+YJMpVy8OvgjCRGl7NEHwrGp2qWYI7ShOIn8QAkl
         6rcyeUh6iI6A+nc2QvX223nBP43xecQZycbaiwrAE45bqNI/q/21Z6mJd0UUudxbdd0y
         0J/VLzNuCJbyRHsM926z7qc/TCrjG4mjx5U78k82cJ7Vn9a9Z4lMv03NH6egPPPiId1N
         OJRkXciT/25mlWbuY6irNm7KgcXCaQkYGYNSAwsjkzPFRhZZlv1ZGOeaFHV3laGsvF83
         cl9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796665737; x=1797270537;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8vkKxS8/Z/m6RWwc6XRBmOi4flkG8sHiFxl02EG2+VM=;
        b=Oodi+cujPY/6cu9JLVw1c73ZFPPEQFUPEq7WyRpjtrg3nx1QU1c/O5iBJXJhEDpg0C
         GCSgLU6/euEKNeywL2cO6WW4eNgmQ9fykKlxTxl0IvcJPvj1x4/JhZnOV8x/nFXOzut6
         gxgwENGaj/CtkkRgV2gDCndAdtkgTN6Uz8XB+sXzMDUx2cTBcAyWCqq4EHkrHpn4zQbU
         MMtsWsXHz0l/Ib7tKQo5cSlszj42Oe8nP7FLFZB5JXpUEiEN9l5+mH3fRTgP1A6gFjTv
         ImABGqek08YCxQwSRmXZyyXpQREbL32Nh1+7CQoAXr9HzJBd8uCXYV96NZhdinSrT1Lu
         UkzQ==
X-Forwarded-Encrypted: i=1; AL+hErEVkaA2eRCDbM+aC+PUooaPzaJKflvStyZsu80Ml8VoXQeCCexE/kj9+rQwiESHPShz5A1en5o=@lists.linux.dev
X-Gm-Message-State: APuU4Z8NIBUjBmRtKXdt+CoBB5X/aR1S6v/JHYcEu38BMQ59kw/NGBsC
	YNaG0iYIBxKdXo49M1Kke2Tk3iwGBLhuRnpjwYnXrDaND6mx1w5xlx7Fmlp5gg/idUIC1ulKHsM
	OoD5HG972vlONhBBaBANeiNmyl3V+S4LNQJ7qiVben1Hap2JPE7IbTx5Q4SI=
X-Gm-Gg: AZFdTZdm0OW3saSJ+Ei5C/Bg46O2/Ti/rbXN8Nq+ZNvZ6vvO9d54j83HPulx6j/W8wv
	dJSHFulBLmZiFPWiVnDTrd/kN3dFdlfc7RiHe71r1LmI/Wxg8am9sui32lYAcJ5bV1p+XLwgyhO
	5ZNxkMHM6NVqmSb2CQlV/Ps4m4WGyMV3jbzFS+0VLDwcTkOAuZ7VnExQgRVgVw9PaqQzOP4kl7Q
	r4naD24KdnKnVyzacW52KuEl3aHLD+P641IAYPB6kWd64STqQnEIE4uf+eS5P4pB06i6GEBKPoS
	M/8lkjPPRi+Hsw+ozs7ypS5GM4RcyCyyn2XHv5625BgIH/hUDfK1wMu7ykX3LbTaIFtPzt9vSu2
	GAYFkBFtjozHzOouObFyPyV9fO17IXUUFqBDRBiHMNcQqvjuYiXvzRSU1hcYGDw0+wMinfgbx
X-Received: by 2002:a05:6820:a297:10b0:71b:e304:1cd5 with SMTP id 006d021491bc7-71bf22e9beamr5661978eaf.88.1796665737455;
        Mon, 07 Dec 2026 09:48:57 -0800 (PST)
X-Received: by 2002:a05:6820:a297:10b0:71b:e304:1cd5 with SMTP id 006d021491bc7-71bf22e9beamr5661926eaf.88.1796665736869;
        Mon, 07 Dec 2026 09:48:56 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef0ccbd5sm10580814eaf.5.2026.12.07.09.48.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:48:56 -0800 (PST)
Date: Mon, 7 Dec 2026 09:48:52 -0800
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
 <enju.kohei@fujitsu.com>,
        Fuad Tabba <fuad.tabba@linux.dev>
Subject: Re: [PATCH v6 03/11] KVM: arm64: Dispatch stage-2 destruction by VM
 flavor
Message-ID: <20261207094852.00004788@oss.qualcomm.com>
In-Reply-To: <20261204115725.45272-4-steven.price@arm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
	<20261204115725.45272-4-steven.price@arm.com>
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
X-Proofpoint-GUID: YZC5RHiTz5kK5QwXWqt0ljsECYRn3ZDy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2MCBTYWx0ZWRfXx/nksD8NLCM7
 /eE17sxKK/FQ6RqV21QlZf6xCF4z/qMBER8BD6fVvXODvizunDWmTgJu/r/ah+x1qNk1sckkJ0p
 PoiYUb0i7xL5XKjSBYenJt/34RmVtMs=
X-Authority-Analysis: v=2.4 cv=QeTzLcbv c=1 sm=1 tr=0 ts=6b16f18a cx=c_pps
 a=7uPEO8VhqeOX8vTJ3z8K6Q==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=6sauSU7HKS4tPATi3bIA:9 a=CjuIK1q_8ugA:10
 a=EXS-LbY8YePsIyqnH6vw:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2MCBTYWx0ZWRfXzX1BA68VISEq
 u7NvlKelmDrtxiMeX3ewgBR0h0l3UrMLdkkrdFVMfWPxf4LS9KN807UEs8rzoXz6R2k5vhvWqCA
 fHzpf+M5AsBrD2kn9PxnfP7+vnmQhnYozqxHzURrA6/3wSgg6AMm4VeLP7+0U2Q121qpawoWx0G
 f216U2iFrxAECwYMBSmt37zTjIZNlzY6GxMA+H0cJpLva0dxfkEDsIzETVwrrWboXaBjqA/dJ0k
 /maVwsfwkZjZn76O+zdhCK0+JXW8ote6pFAgyaN/4kb938AYheTujnMl/FItl56jSv5vb1zZ0WF
 2IAfrTAqZU7ENk6lc8/oPpgxp0bRE+KeCP8wgPIvt0V1572qHBl9jDsF67WKAOcVY43EqgS8TJa
 J87nul3PJEL6IVrrrrU3xTX3L8Rn0XUgnrLg+8gQREbrlcom1Kv2G9UX93/HObsJc8uIem80cVe
 bzi5Ev9JiT3x1hvKrlA==
X-Proofpoint-ORIG-GUID: YZC5RHiTz5kK5QwXWqt0ljsECYRn3ZDy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070060

On Fri,  4 Dec 2026 11:57:10 +0000
Steven Price <steven.price@arm.com> wrote:

> Select the stage-2 destruction functions through the VM's stage-2
> operations. This keeps the native and pKVM paths explicit and lets a
> Realm provide its own destruction callback when Realm stage-2
> operations are registered.
> 
> Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
> Signed-off-by: Steven Price <steven.price@arm.com>
Seems like a reasonable refactor to me.

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
