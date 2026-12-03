Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796301238;
	b=NRjz55S7F4i1zXPNqtuMw0SBJmblquETkyRbm2rql8rWQ/6C01QLSNnHXatwSdnrUd/K
	 cJYRp2qy/MXtpppHNfiQN7rj6zbwV86Xr559mpbM23pLcwHD7YektPU5LDQMSWQJ4JFNr
	 4iRzRHJQGqMuUVp3OehcIZ6Z6c9vrIy3MwsvV6wTz4q9Gp18YjvEt9UjVCDeY3mYravoZ
	 GmqKtykwf+T3E4PIsVCwi6dO2Py9PoHXQCZzxXGjiQC+n6M9IiHihCTxWBaB7y6onaU1N
	 mGYrzFU2Lq+TpBJ4xVFHHh4BzeUejyyUjTh6R4LwfNf7WeFWGdCIn14uRn0kclgjiSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796301238;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=r+W0iJS7z9ZEXny32/4HZxGFrhbWCWiIeUj9yoml83A=;
	b=1HdI1nS2ZWaESciFKwL47uLuf4ovD+UddimS0Btlnvqn1itrn+uRmtiRmS7IeXFQDx3n
	 iM1jWVq9IxDCLFktxyubeKqJYitkjJvpahihzoWDTV1Qw39YGVeV+qZHe4QzSytpCDZ++
	 4JNDijUz0DJ96CLlfasoG+cDAb6pI058Ggeci+6J0KBZ43dWy3bvSRrS4ESC12Mh/Wr6w
	 LEMqLf4tsWZywAJxIIb6vLzO9zy4GMcCUDvEn4VgtmQSE1JRNh7iETqUaHhUGeQMfdp9U
	 DHDPzH0xO24xVrC5k8TCBncBBgD9kDdx11tltxiEl7RLgRsBnE5jrZIWweo88CviWdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UWt4Gad6;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38F66606A339
	for <kvmarm@lists.linux.dev>; Thu,  3 Dec 2026 12:33:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38F66606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UWt4Gad6
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AYv6D3166129;
	Thu, 3 Dec 2026 12:33:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=r+W0iJ
	S7z9ZEXny32/4HZxGFrhbWCWiIeUj9yoml83A=; b=UWt4Gad6T++P8EUFLjuvdK
	QjrcRLmytFKEuq4R5XiySP/1VF/d8TCZgIGvWpXyMhk7vDlHsF8IqviKw4Mjiuj9
	OBNPsDhQdI7RnGVdNgddrsCB8e/HqtEpZ9Yp8UeEAaUG7kTcKu6sX0WD91c1h/YN
	6flfa6YL/h4+37teQPqo7cw711ITCM37WnvCgWY9C/dlBe3Crp4xXFuMQ3cpBVI/
	Kkc7XflFQvLxbFEWzdjC2gQaadqhNnZ5r7OUjU3PhnL2ji8rg0QbuUXHyfOEeG9U
	Zn0QzNCXv1rMMpbOLSatdiuLcm9NgXzbLoOAxYGIVnYvey1l0Ob2YjA324XUrkGA
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pkuewf4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 12:33:32 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AJFjU3433119;
	Thu, 3 Dec 2026 12:33:31 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4ja0pq8dwe-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 12:33:31 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (smtpav07.fra02v.mail.ibm.com [10.20.54.106])
	by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B3CXRIm54067630
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 12:33:28 GMT
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D100D20043;
	Thu,  3 Dec 2026 12:33:27 +0000 (GMT)
Received: from smtpav07.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 50A8620040;
	Thu,  3 Dec 2026 12:33:27 +0000 (GMT)
Received: from [9.68.16.159] (unknown [9.68.16.159])
	by smtpav07.fra02v.mail.ibm.com (Postfix) with ESMTP;
	Thu,  3 Dec 2026 12:33:27 +0000 (GMT)
Message-ID: <d1f58d1b-1c5c-49d1-a59d-1f7efa839e30@linux.ibm.com>
Date: Thu, 3 Dec 2026 13:33:27 +0100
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
Subject: Re: [PATCH v4 08/25] KVM: s390: arm64: Prepare for sharing arm64 SVE
 and ftr-reg code
To: Steffen Eiden <seiden@linux.ibm.com>, Marc Zyngier <maz@kernel.org>,
        Oliver Upton <oupton@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>,
        Joey Gouly <joey.gouly@arm.com>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Zenghui Yu <yuzenghui@huawei.com>,
        Catalin Marinas
 <catalin.marinas@arm.com>,
        Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
        Andreas Grapentin <gra@linux.ibm.com>,
        Janosch Frank <frankja@linux.ibm.com>,
        Claudio Imbrenda <imbrenda@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev
 <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Friedrich Welter <fritz@linux.ibm.com>,
        Gautam Gala <ggala@linux.ibm.com>,
        Hariharan Mari <hari55@linux.ibm.com>,
        Hendrik Brueckner <brueckner@linux.ibm.com>,
        Nico Boehr <nrb@linux.ibm.com>,
        Ulrich Weigand <Ulrich.Weigand@de.ibm.com>,
        Arnd Bergmann <arnd@arndb.de>, Paolo Bonzini <pbonzini@redhat.com>
Cc: linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
        linux-kernel@vger.kernel.org, kvm@vger.kernel.org,
        linux-s390@vger.kernel.org
References: <20261127-sysreg-v4-0-a6318d18aab5@linux.ibm.com>
 <20261127-sysreg-v4-8-a6318d18aab5@linux.ibm.com>
Content-Language: en-US
From: Christian Borntraeger <borntraeger@linux.ibm.com>
In-Reply-To: <20261127-sysreg-v4-8-a6318d18aab5@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=KZZHIgYD c=1 sm=1 tr=0 ts=6b11619c cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8
 a=lJjG-OZhVx6VIE4jegAA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfX9flwWqKXvoGI
 sAijSTSUbKAGRIovOaJ5qNoDaGAFfVaWhWIPLWMlVmQZCuqiIL8E/YGeATzo8FFgrTbNTunbNuq
 /XBbrL+h5+8banv8m41SK4u+X3+7A41/lRgsKy5yoD1jRiv6UrK86hb+1iwOrNRSZrjcsh6lmx4
 7zF+H+jrKW7jshLtXZlq9RF3lOPN95w59FIzZYdlfyXIM1EcqLCtUptU9W75wcsiaUcG/eplliY
 VKmGbo90Aw2E4ReO/3b55PNU7cJ9D8o4QYGFqkW+uBRXtKpSp8Z5Q84ssfSEnFZA9LT4zQ0NgNM
 kapOFfC+vzF5is1gqBopc4T1LpIH+nwCVyKmNCdxdmQ3otCd3z9DL79NNTLSyOHVS5qRmtChgFV
 ZaEe/bP+uJOYL19d1e3UoOY33h6GcsaYyp7c9G/dO16CnVj26Z1dwVzye+YieMSzGgWJILPM/Md
 cnV0f4rzRCfsOiirwXQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfX6o1k8iGZTHwV
 22/WBUT/HsVP0Ed16M6xHTmluR1FZA5PUnsNxg7pAvVwEavd/w/CES/Xt/ppYeZjpQB+HDT66MV
 fSCaut2zwToTUXflhLylLKGwuiWA0rU=
X-Proofpoint-ORIG-GUID: 8LSTeWwNBX8EtpYFTX7Vj2gV-WTZPCqT
X-Proofpoint-GUID: 8LSTeWwNBX8EtpYFTX7Vj2gV-WTZPCqT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 malwarescore=0 adultscore=0 spamscore=0
 suspectscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030048

Am 27.11.26 um 15:22 schrieb Steffen Eiden:
> Add required SVE and feature-register definitions to the arm64 on s390
> host code. The definitions are required to be able to build shared SVE
> related code.
> 
> Co-developed-by: Andreas Grapentin <gra@linux.ibm.com>
> Signed-off-by: Andreas Grapentin <gra@linux.ibm.com>
> Signed-off-by: Steffen Eiden <seiden@linux.ibm.com>

Acked-by: Christian Borntraeger <borntraeger@linux.ibm.com>


> ---
>   arch/s390/kvm/arm64/arm.c   | 2 ++
>   arch/s390/kvm/arm64/guest.c | 6 ++++++
>   2 files changed, 8 insertions(+)
> 
> diff --git a/arch/s390/kvm/arm64/arm.c b/arch/s390/kvm/arm64/arm.c
> index bd9d85235f43..29d3add0bbda 100644
> --- a/arch/s390/kvm/arm64/arm.c
> +++ b/arch/s390/kvm/arm64/arm.c
> @@ -8,6 +8,7 @@
>   #include <linux/kvm_host.h>
>   #include <linux/cleanup.h>
>   #include <linux/fpu.h>
> +#include <linux/bitfield.h>
>   
>   #include <asm/access-regs.h>
>   
> @@ -24,6 +25,7 @@
>   #include "trace.h"
>   
>   static unsigned long system_supported_vcpu_features(struct kvm_vcpu *vcpu);
> +#define read_sanitised_ftr_reg(_id) 0
>   
>   #define __INCL_GEN_ARM_FILE
>   #include "generated/arm.inc"
> diff --git a/arch/s390/kvm/arm64/guest.c b/arch/s390/kvm/arm64/guest.c
> index 4ea6fe2c270d..8b5ee9e79a4f 100644
> --- a/arch/s390/kvm/arm64/guest.c
> +++ b/arch/s390/kvm/arm64/guest.c
> @@ -5,6 +5,12 @@
>   #include <arm64/kvm_emulate.h>
>   #include <arm64/kvm_nested.h>
>   
> +#define SVE_VQ_MIN	__SVE_VQ_MIN
> +#define SVE_NUM_ZREGS	KVM_ARM64_SVE_NUM_ZREGS
> +#define SVE_NUM_PREGS	KVM_ARM64_SVE_NUM_PREGS
> +
> +#define vcpu_sve_slices(_vcpu) 1
> +
>   #define __INCL_GEN_ARM_FILE
>   #include "generated/guest.inc"
>   #undef __INCL_GEN_ARM_FILE
> 

