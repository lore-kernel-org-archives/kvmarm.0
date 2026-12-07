Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673184;
	b=ZSr3Ps6CH2xarT4NrBbA8/dxnhD1iHLeVdcUEk0avMyxY3qvp4X8ro9Zg+zhLFdQvUCG
	 QoEtX9rtyRJvF5SC85PCrlg3YMUUHOFf7lq5+44u73T9rQZAdpcMcYOOIp4PNGYlwVDTd
	 au2r/utkGWemID9uNa62e+484VyaAOwyVjXyRK1FIh6QXT7RkdlW9VVq/wI2ZwsiSo0vd
	 C0xZXkHX3pB+4T1Y4LhebifXLZFKZCHRlbK9R7l+NjcuxxoztHzi02tL5DcAzL0li36nf
	 nJzlAmNiR/FqnN7qQiRxFyawHowvan3mFTYIgZKteaHJv1+Ms08DuRPmXewoAHG8rNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673184;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=T/jEx7/CLLa2/odw7/F4jtcF5bnRDrf3YbToykZlW0E=;
	b=iSWxqpDyvP79rhAdVyAfkJxegNg6yw16Ahpthhur6jcmS+9Gh5VKkQTcA5hy/d9PNbC7
	 yKZQlxTOzvbhirasC140Vtm3845xauunbOPd4AmYc/DSb6E1M6uDrUvrEHFMzDSa5SDRC
	 pDa2B9XlW4JX/T9rGB8iYuKUX29RPPmM1nxcuTUakpxrQdZwmstGwxmx4kBn0H7fMbi9R
	 yZP4/Y6PNf5Cc5ApzT/8HilYF0C28s8/4aw3OmFTDJWl1zln2DAXUDVZHaoYAS3hWER4M
	 /c/+87klC3nXhw9c/WdOqv8IjAcZ6yvR63Z+g/8Lsqa9G7Itu8Gxm5eYg6ugJYP9CEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BIsd4VHL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bv0Zc9Hb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10815606A32F
	for <kvmarm@lists.linux.dev>; Mon,  7 Dec 2026 19:53:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10815606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BIsd4VHL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bv0Zc9Hb
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVbgC1195570
	for <kvmarm@lists.linux.dev>; Mon, 7 Dec 2026 19:53:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	T/jEx7/CLLa2/odw7/F4jtcF5bnRDrf3YbToykZlW0E=; b=BIsd4VHLe4YZ7vwy
	fFy13orJ+tjfml3NYGdljI+6WBszX5hiJIa3GSxjZT1JGy5N7yTe2Tu//Yd5VHGq
	eBrcOtQg/LiztXEiDzVohqksonVA0rBIE4vyY/7yakUEepv0k06TLNEOEJbPKCLd
	VNJRTIYK4MZwHn2IQF+nscVPrmFhqH4mt8Fzc99phXXa7KqRX/m6keb2KNTaOR9q
	C8AyxUl5WOwIyy4OaajuXx7ys8t/GeZAtyTkpNAfxcFiAmmbj7Q4XRo/uOWLk3Jg
	K+Gm9KDXPDY8wpaoemX11yAZDAD3bAbKBrjxGhQHZQbX8a22fsD04nfPukM0bUqm
	vR07BQ==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqt2kv5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <kvmarm@lists.linux.dev>; Mon, 07 Dec 2026 19:53:02 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5ebd4f4so6985003c88.0
        for <kvmarm@lists.linux.dev>; Mon, 07 Dec 2026 11:53:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796673182; x=1797277982; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=T/jEx7/CLLa2/odw7/F4jtcF5bnRDrf3YbToykZlW0E=;
        b=Bv0Zc9HbK/S4YH1tPHfgU/thpCpiClqWQFwZR0znuX3cGw4dGMBmIIW8Ym4l5WyP9O
         WpMVn6sC3LCBjAZaqnx/EWd60e0z9Nhfukb9MtUcdGSE8Lrqn4ZG06f4O4gflVh9jWEk
         8FyB+ftMwLW0G0odm1AERNJ5Ph4uPRMAfodb9CN6H/pIFAGkk+4+DPxRbwLoenmvSPip
         yKKLyp6xV/EamSyz8kE03ROga2D8emK62tSDq7A2aSUV1DePkFv4fBLSmkvrH05tvam/
         Nu6BJBo5+oUpBOURTceqIbqmyIamq4+slE4EfyxPH9xFhEu16XtZtvacePg7DWxMvqTp
         kwCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796673182; x=1797277982;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T/jEx7/CLLa2/odw7/F4jtcF5bnRDrf3YbToykZlW0E=;
        b=nwLhvh/vZUr7iNYqcrM3bjfj1FlPZaBJ57l6PRMLQxUeJS8z2xFMkrA2p+QIKzaCYD
         UhXTgDnGL80JzgK3fXrXUFls5WDUOkj/ttrZXYGw42QY5AWPsHJ8VbacweXPgd0DHajn
         67nifsa2oEckNCdogiwBOyzgopbld9TN0FEO1kpKW/1HnnkyzRpGx9iLL/r1/+Wbylq3
         2AqzbKgaroXkhQlhQJqPysehGZV3+yVc305z2amYSXNYCIN7I32x5ILtMbCAlhC0ks4j
         7FKbzzvqXQYBwM4ITgPRe/axrcrw662/8FZn4ICtEnRkxZSDMkjWgOdBoZRZ+yzPqrnW
         fGmw==
X-Forwarded-Encrypted: i=1; AL+hErEWvpAxVkd6Py4fdTHQ/liPi0izajqvISHr7LQsmCdOiM/uXHcpWS9MBD98O1CvfdAcRuiVBfM=@lists.linux.dev
X-Gm-Message-State: APuU4Z9eosgh0wa6kWrt19FwxJDgC468oyKBMjRrppZf6Um89s+69O1s
	nbjxi5SjhbmU1RNxRCU8H8Cy+jsbG629v0EQ1N32u0zz2l1IHTjFieZ44k/G0Fr2i3bJleBcpIj
	PF6pwddn2xebGj+fPz5NhVuaFUsXBvNm1u3IC8xPFGXss1Vp7WeKQ36xFNZE=
X-Gm-Gg: AZFdTZc5nHUQY5RnLQz7Yy04rvKv+pGGFESHMHpbXFtZZbPsDIT4D5is0Dr4dfcH2lG
	V89IwfFupCDsXDoJBp48hjrGnHYgilceoLqH5ZXCYQIdror7MR4zGoszWkd7TXwS2wEcadSh/o6
	N5uXZdk6TRwQvNQ0nGRl4floEri8VTJR61C7omL4XXw4Wm7geHO0Ayvg0WkY2b3mo0yaBAe3kOw
	KFs9GZosLPvhdyUmWUT5h1gjXxs5/GuiWCeJWFmPdhmptH29YsWpJhKZBzkdljV78bweiiUxIGG
	EMyJPZhj5EwufXKzmEBkEzhwR0fuYQg7jVyuyAB6b7rvNnXWYXi9AwLdaA354+rSs9xsrioEhNY
	TnfxYi+Rx2NwNqNavbiQ0ADOczGMuGVKAQyX3oZ+bTdDLWoqQRNRwz93b1M6OjXdcACuBW4eb
X-Received: by 2002:a05:701b:220b:b0:144:fa57:c617 with SMTP id a92af1059eb24-1b5d710fcdemr10895492c88.34.1796673181638;
        Mon, 07 Dec 2026 11:53:01 -0800 (PST)
X-Received: by 2002:a05:701b:220b:b0:144:fa57:c617 with SMTP id a92af1059eb24-1b5d710fcdemr10895449c88.34.1796673180896;
        Mon, 07 Dec 2026 11:53:00 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d0e64sm36981763c88.2.2026.12.07.11.52.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:53:00 -0800 (PST)
Date: Mon, 7 Dec 2026 11:52:51 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Steven Price <steven.price@arm.com>, WeiLin.Chang@arm.com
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
        Vishal Annapurve <vannapurve@google.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Kohei Enju
 <enju.kohei@fujitsu.com>, abhishek.gupta@oss.qualcomm.com,
        Venkata Rao
 Kakani <venkata.kakani@oss.qualcomm.com>
Subject: Re: [PATCH v6 11/11] KVM: arm64: CCA: Add Realm stage-2 MMU
 operations
Message-ID: <20261207115251.00007d88@oss.qualcomm.com>
In-Reply-To: <20261204115725.45272-12-steven.price@arm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
	<20261204115725.45272-12-steven.price@arm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2OSBTYWx0ZWRfX4+zJJ6PeBSHc
 JN1mh4HMdpji0N7TNHwZ1hnCw6rnuPryzKM6LRq+k/UCIIGFIoRfsDtpVDLxGZdbtsgReNR4n+z
 xMj63uxCmszkjewtcrpSBFixa7G9iHQ=
X-Proofpoint-GUID: 1aTy_01C95wKAhMGZ2KAGlA6yijN3xBr
X-Proofpoint-ORIG-GUID: 1aTy_01C95wKAhMGZ2KAGlA6yijN3xBr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2OSBTYWx0ZWRfX1esDGy1HXo54
 OdYkV5YpmxG0aHxn7yjAJj9ENxd2yHFknrQoxbkH0EzbghwW/pw1ngnzEC63MtWlKEaP6fdkFeb
 L0duWQP4xRaqMVzRzXu3BEYmgiqTDS3AWKw/am/KQ8d0Tj6GTkB/ldIzpuQnuHZ1RDj7Bt2+L83
 1W16mPEZjnYHCZnBhEex3ljQRAxR9Jhqx7NS1sB20F6uPlRoEobAhVkQpBKUGVGDNRL2FNtBlC6
 CbQqnasOqrm6eiPl7irfa/is94hFbXkK7TAvKQfk+VMI32YG9BVWHBfbeBTE/YXWLw+0WfEMUal
 bsq5dc4EfFtIPuXnrrrPdKPG6dppCsp/utoBK0MW18f83rDe3i5Fy1YwMmZyEVKvBwwfZzAI768
 MejcDsNnralEwCgVKrIfBv34BmflTgUpJQZh2vaRl+uJrNFxmXzWJczUASpNp+l6r+9NBpSrThW
 FtYOtkPECkwMF1S1+CA==
X-Authority-Analysis: v=2.4 cv=OdoNnRTY c=1 sm=1 tr=0 ts=6b170e9e cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=aDL7SARVeSkY3_eHlVQA:9 a=CjuIK1q_8ugA:10
 a=vBUdepa8ALXHeOFLBtFW:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015
 spamscore=0 priorityscore=1501 bulkscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070069

On Fri,  4 Dec 2026 11:57:18 +0000
Steven Price <steven.price@arm.com> wrote:

> From: Suzuki K Poulose <suzuki.poulose@arm.com>
> 
> Register the Realm stage-2 MMU operations now that the RMM mapping
> and unmapping helpers are available. Route unmapping through the
> RMM, and use the Realm-specific fault handler for Realm memory faults.
> 
> The RMM handles TLB invalidation when stage-2 mappings change, so
> the host has no separate TLB flush to perform. Realm stage-2 does
> not support access flags, including for shared IPAs.
> 
> Realm teardown destroys non-root RTTs through RMI, so the Realm
> stage-2 destruction callback frees only the root RTT pages.
> 
> Signed-off-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> Signed-off-by: Steven Price <steven.price@arm.com>
> 
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>


Anyhow, I'd been meaning to find time to look at this set for a while
but am glad to say it looks to be in a pretty good state.

Hopefully others agree and next cycle we can all move on to the next one
patch set.

I checked with my colleagues earlier who confirmed we've been testing several
versions of this series. Hopefully they should confirm with an appropriate
tested-by tag. You can take this as an informal 'looks good' to us in
the meantime!

Jonathan

