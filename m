Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244299;
	b=PyvicJ5pJ9m4lQ9JBODoBUwfdCHf1KjxxBQn5XRnQDHmAAf8cBgElGd2srxMAVJzpWxF
	 C12YloQSCh95tucw8IuIYej114YdiWHRSsF99EAOpsMrIJAXKemlD7Iqb07yMMRdgHvOy
	 E+BNweVZZbB/wWhjoOll0FdSzGUjOARzmXrpD1/e1JUWhQ8HjXsnbAr6MC7LH71GUEIht
	 wrWHCpmVmmZFdPGCs1k/tKM1K1qEJj9xmZr3q7xOia4LYNrBvbjQchnJpTPqewdvV8dLW
	 EHLgsZSsr+s7Ts+K+iM6TlUpzv0okPDNBh8QrjcSjwReT1zgxtrTMlCWGeDTIyUfW4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244299;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZbmYcemO40tp293DOV5GQy29RJz5Z/0oB/P43XhO2lI=;
	b=WfkUHN/zXmF1fEuuZpuvbJwgr4oQFHJGYDzbgKeTA6OtUhzJuX63icDVHYIlVe78x9nR
	 lEJ6TOlAy3G52lj9vpXtQxyG8cgegjUQ7GIapwCbPRgYsZQNm+0W8fsMCC3Q3UoTYWG2j
	 o5qbXOC8qUGF4yynnlYsVHyATURJQ0zUH2tfksGC7sEv1UErILMX97G2kEYHcY40/V0cX
	 QMFikSipy92sARpVfffZR1i40on+YnzGWHyAvB1ea2i+izdSa0E9qqDx6zW2PCw0tSiUS
	 PDJPTyf/6VD9J3rzsJo6GgnelH1BdfifE5yGS0cZTbKYW0OFiHRXRV/BMOX8Ko+uAow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xeua8JDz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VJvJbSSq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9BB0606A31D
	for <kvmarm@lists.linux.dev>; Mon, 14 Dec 2026 10:31:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9BB0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xeua8JDz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VJvJbSSq
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE9uqwl1404605
	for <kvmarm@lists.linux.dev>; Mon, 14 Dec 2026 10:31:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZbmYcemO40tp293DOV5GQy29RJz5Z/0oB/P43XhO2lI=; b=Xeua8JDzWAXAvJ25
	Tk7oJrwOl3BVT2vJj2Gw2OpEsv8OSFW4XQQf7rsh2kDjr05VcvLUHOxQ4KefQrZ/
	KL14lVODwO1ITeGf+O+4GGVbDke7MKuEp1PGTpY6g1aMGB8APOM7901XHI6ZqUpV
	VwWQfQNh777RXQQQto7TgNHeA3IDZGhku8hFqeVg/QeutcjNAYQOgX933PHACGUx
	LDsIC1/S4LLyjfOYYQNxlrIr7ZJll8m/a5OUL4si2IRX/PsVabOZ+cmmFYbg6cgx
	G3XQxrvrljvfm3DfLOxdS1ZMORCJkTW/fnGV7HyUhEri+cd6icK4vNL+0nSsn4rb
	AmLNpA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje98845n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <kvmarm@lists.linux.dev>; Mon, 14 Dec 2026 10:31:37 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e3d18c5d8bso3808236b3a.3
        for <kvmarm@lists.linux.dev>; Mon, 14 Dec 2026 02:31:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797244297; x=1797849097; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZbmYcemO40tp293DOV5GQy29RJz5Z/0oB/P43XhO2lI=;
        b=VJvJbSSqVIYoLhKUrrHgCV1eW5jj+Lsohritgfxl0SoNQf3BKuc3ET2bT2tEya7tOe
         85q5ZImL2Go9UQvhnOD3HrnpCkvphRwJ7AbLwSdBeDFlpoe79/9xX6WFT2dXopDt+VCa
         T8WrQFv1kDyNf40dXazwUEjhb/V2B4sFDPuLLM90aeCOkZO2OUTzIwqrSDsPm88AfRLn
         RNwaQGYdHFQpjJ8lKWqKoIdAThJicf6l3uPN15I69DwQjoEPaWV8J2qi4ahI3dCGwgnL
         RF4OonQ4oMo5exEoWsWBjuPMESSNU9kacTXf2CExim0408t9rCihy30oj7Dd3hPXLyJx
         ORnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244297; x=1797849097;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZbmYcemO40tp293DOV5GQy29RJz5Z/0oB/P43XhO2lI=;
        b=aCnweY/H5JueFNL6JMdH2nV8DeCWWs8+9seoHukODUN6X0Vu+m+v5VgfzJrACeW8Jz
         EBJlZE869dV3LPYCKoJ4/GCqdTJmC3g2cmVc7otODKq6RptmdkF0uuBLABXBUBTtSh3s
         9MYzYUZAmRNlRapHcQQlru3ArzgQOBy6AezyDh3xjJ1425sl8m/bqaMJS+xTiVGmhHE0
         RNXZK2Rmrm5pQHEhURUfmfyVWxycEq1MyWlsx3sDeiNz9xhEg8z66e1iVap0iqyzqqrM
         s1JgJKhUeT+R+dE6tbaI0VIE59cLrja0SZspqXwc0t3+RwCnAjSE3W//hm0vGuECGPGW
         oQ7g==
X-Forwarded-Encrypted: i=1; AL+hErG+NQk45O68pGzLS9V85pvyp6rzqTy5s4uWjJfI8mWi8dKNWoSymXKHE4SC9uQY4rdSsf5+89g=@lists.linux.dev
X-Gm-Message-State: AB4q+uG2tbk83R1wlzqqez/eNClfM0uLgirVRD2gXvbuFKU+iGwvYbNt
	0iQwsvX6J8jbeoTS/hbZ/b3DgRcah2VR+JveRIBxASNGTEeYlWq53u18BNR4p4Mo6OMaed1ZphH
	c98eG+jlJyklGQlQQGauF96tFkHVYu38ZlVpLx/s0LEQvQFMpFgvviBrB60U=
X-Gm-Gg: AZFdTZcJtEyLo3oyFBphvrz8Iho/lm/eX0HixZb371QsynxcXzZ21CWeanrs0e6Ktkr
	P0wf/PGSZD2D/z6SIVBB+K9oI4RELbOKAEnYZtNbXSJL8b/bzNqbR7NKo3GqB0+9XBDmcJIqmbT
	8BhOkUn6eg6zWKojyYsTjeGf1XfscYb27Qg3XMM3OBO62WuN2qDSPS+Ra7mH91LkRCJgDaIy0k+
	FMA898waU+IhFHPci2kMn+VlCyZYX5vFztNQ2fQcQDbjERkhlVw4NRpRCMpnA3JErwL/C+TzUOa
	uCss12SPyLWRkmo+SdUNGm4o/TE8nXjUFRkgfcx969VVfu9cIqUwfHjQWzTbXVnYiUIHPdhgmjV
	WI0VDGDpGZc0oXeOciXAiMxW9oAcy8kx7KSmyT6JBQ2Sg8W00EqWGYIN5T1+5PyP1QYj1D9Tn7x
	L0cBsv
X-Received: by 2002:a05:6a00:94e3:b0:8e0:f7a5:887a with SMTP id d2e1a72fcca58-8e9eafa0101mr4005761b3a.34.1797244297166;
        Mon, 14 Dec 2026 02:31:37 -0800 (PST)
X-Received: by 2002:a05:6a00:94e3:b0:8e0:f7a5:887a with SMTP id d2e1a72fcca58-8e9eafa0101mr4005730b3a.34.1797244296722;
        Mon, 14 Dec 2026 02:31:36 -0800 (PST)
Received: from [192.168.0.4] ([49.207.196.207])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422ff558sm3256152b3a.4.2026.12.14.02.31.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:31:36 -0800 (PST)
Message-ID: <f43b2bd4-bddb-42d4-9a58-56d02063353b@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:01:26 +0530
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
Subject: Re: [PATCH v7 00/11] KVM: arm64: CCA: Prepare Realm memory management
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
References: <20261210110722.31693-1-steven.price@arm.com>
Content-Language: en-US
From: Abhishek Kumar Gupta <abhishek.gupta@oss.qualcomm.com>
In-Reply-To: <20261210110722.31693-1-steven.price@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b1fc589 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=a2z+93w7uOJ5+kG0VH0VwQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=7CQSdrXTAAAA:8 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8
 a=Lp_qtGzt7wxX6MAZbs8A:9 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22
 a=a-qgeE7W1pNrGK8U0ZQC:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: _5gWFskW45QPDBqes1JDhXvU9X__6s3t
X-Proofpoint-ORIG-GUID: _5gWFskW45QPDBqes1JDhXvU9X__6s3t
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MSBTYWx0ZWRfX5UbMcoVAphAU
 6S+bc8c6qn+4Pk2bXxDMHKVT38s5GufvaPkUDUwOIaC004Qn3ngPwOmhE3q4xayTW+JbKdA8w+3
 /cPaqiBnhE+vgdyLNSdAgzQxXv+Nh2pBCA9yONEsL8iOFAY4BhVHisl6iVIrXhjAqbHacQnhJk4
 SsxNHtC13ZAcBDQvEO4Dqyox6uO0DzlpJt9bjofYlmbCBMK/EpOZJMDkJnOx6J/q+JgYhVCkqEf
 fEjAPBTBbw0sz/BT3gLlyFS1KS4VDZumLkwss1hAFfXkrp2qpzmQvLj0gPZGl2X9pylUZf9dGyp
 FVA4noFaPQuuVpcnxggvcmxvoBUagwoaCaFP5U6ntZOJYBlx/iBLV614jTN+b+EC6IGcRZ9J76t
 2Of3uAxeKUy39Mh2knbjnFyXNTckPd84i+x/1Jptf3/Sgi3CrAV3GsQFumge/tUNJmN+1YQuwqT
 8ps2geeoryT32YLaLuA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MSBTYWx0ZWRfXwBB6hz0jtVhZ
 mJ9ZQiCPnySM0m6Ydhd3dXM72hZlW/7+JxAh5HDWGuxaCn4z6VnqTkCfOhNpwKva4Ph3V6BG3kT
 T4sDRbXm9wLibfPurKusDa5uCyjLSjY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140041

Hi Steven,
On 10-12-2026 16:37, Steven Price wrote:
> This series adds the memory management plumbing for CCA, building on the
> basic RMM support [1]. Thanks to everyone who reviewed and tested the
> earlier versions. Although the changes are relatively minor this time, I
> haven't kept the Tested-by tags as I'd appreciate it if you could double
> check everything still works.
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

We tested the v7 integration branch [1] on our internal virtual platform
and successfully booted Realm VMs using both kvmtool [2] and QEMU [3].

We also ran the kvm-unit-tests [4] against the integration branch. All
applicable tests passed, except Realm PMUv3, which remains unsupported
due to a known RMM limitation. This is expected.

[1] https://gitlab.arm.com/linux-arm/linux-cca
     branch: cca-host-mm/v7/integration
[2] https://gitlab.arm.com/linux-arm/kvmtool-cca.git
     tag: cca-kvm-v20
[3] https://lore.kernel.org/all/20261109223110.1619504-1-mathieu.poirier@linaro.org/
[4] https://gitlab.arm.com/linux-arm/kvm-unit-tests-cca.git
     branch: cca/v4

For this series, feel free to add:
Tested-by: Abhishek Kumar Gupta <abhishek.gupta@oss.qualcomm.com>


Thanks,
Abhishek
