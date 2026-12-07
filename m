Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670340;
	b=dSHF67fHeomADMqwlBDwj45smLi2BffeeNwUvszrvAy6gH4uRcp0bCLqoBBQAD/z77P5
	 sllUwLl/Ayh+xLkouOaNpELr4KmaM3ox0+2NieIk6kzUl3Yk8mInWmpxRziMwBv1watNq
	 18db1z7c6H0ZnTLh0xnkc/gk55zAGaoHn3qF+o48Bwtmny5kzgCynbPMOm09ufkE7S4Ah
	 +LIKM7Wz9RHGxj/hMCD717dGS2aqaiSD0zOYcmmhiFoPQfmWHOoYCAw7FGCxW0I7LFhcJ
	 gDB3CKTuMXZtOY7H1OkUPr8F5+Uyv3OAN0wZx43WL/OoGGbAOLa50V9/bFJU6VkLEuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670340;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:Organization:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=512ql76QCsrx6xksdKUx8GvNw6pT9Tt8umHlqPorR/g=;
	b=5IdnUwrOXN2qiLcN1S2mqrR7Ev/wRrAybO1uCInml2glwRmzA0aEsdLndMZsyQUpqIXp
	 Woi2iVYdmyn9NX6V3habU/X+lkWe/FzfFuTfJeI7k141KopcMGVv9d/6My7HkmNRdl2Pb
	 fgKMuU+/HupJiaOApaAtwU6F3PHwpPXvnlEOYFFs0CW7VWBus76Whv7L9HRjEIB8CUB9P
	 le8FxEvbqMzvMgyX8T2QHaw8JI6YtUthm03rlJ3BlIlURiDq2jNOxjzwM5U/IbMr6/S9n
	 e6aibC09Sbn9JtOg2C5TspvHNjqSgsghVuXnqBNoOBa/kL26jozavosvZvKw2YQceag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hWkUCphE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HmJ5l2IR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B563606A333
	for <kvmarm@lists.linux.dev>; Mon,  7 Dec 2026 19:05:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B563606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hWkUCphE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HmJ5l2IR
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7J0kVE4060201
	for <kvmarm@lists.linux.dev>; Mon, 7 Dec 2026 19:05:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	512ql76QCsrx6xksdKUx8GvNw6pT9Tt8umHlqPorR/g=; b=hWkUCphEcvmcvJ5D
	2BX4wh1Okv7fy6Hl7QV0+O1WLgOf/tUU2SlWqwP3PdmCGeHapUwS2NbgD+nfQZcl
	VlpwzydrlMbaJ3X79yWznF/M1c2uEt11ueShBuI10O5RzmzQmJl3g1F8KT1xqff1
	Xg1llCiYKm6mnN1UJ1QFT1eOqJurUVWElSEqI1JayGRsivBG1NxqrBUqQp/mIGRX
	gapA5ThHT0jGppQgcuojpnv0/j/lSreYhVn26q3FhdjxCC5iNuRhLCxbczOPMYLL
	J1KvlSZqknMWCcCGDHxZjkYiC+cBT2Ll5oXz5wv3PknAITakoE/zKJ3x6e7qP5GE
	X7En3w==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtauag4n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <kvmarm@lists.linux.dev>; Mon, 07 Dec 2026 19:05:39 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f05b674e3eso98315ad.0
        for <kvmarm@lists.linux.dev>; Mon, 07 Dec 2026 11:05:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796670337; x=1797275137; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=512ql76QCsrx6xksdKUx8GvNw6pT9Tt8umHlqPorR/g=;
        b=HmJ5l2IRBz1XsmttGVHgKl2u8+iEOMYR3MR6i5+icdUxVDU8g6Wiu3yIm620doQI6z
         uaI+O8iXwnkR5MemBujuOc15QuvdxFwe+M7duPWPAZ1tMyUVBsSsk/SebEPay3qF+CCr
         tL8vmOnvff6Y9T+7FcJjLSoWq2KAIMIlvHVPeAsnABcWv5LjAkSLgmdnx17Bu6Dqf05K
         A7H1+QncZGVg5ujtVXVIxYVsqMx1S5pHZoMsgd9S6AP6toRtOxgzt5aXEFt3eVz9AJxb
         VFCV/FxTiw5620t0oPXx94Ed5xnJGJFNWmif0lyvYDIZblCxAgYQ0SzFMuKv7xWnQo0C
         mJqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670337; x=1797275137;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=512ql76QCsrx6xksdKUx8GvNw6pT9Tt8umHlqPorR/g=;
        b=205VTPNgXS+V0lZ6PHXf9TlE8ThQE1iVgYau5XeQ+JnYYsJ3Gx3MkPjs/wbU2O0hvf
         x6tXFbhG8t7ApNyjiqeWpTD2oIhz0dxWKb76EJXIWLUPyFJtjZ7xukmZW2X2XmxcS4Bz
         IMCmuXWCHyjWlGZJIHAvcQFaLUI8w6oAQHDIBm6ykvUfjR9KjNsoyMULPy78Z00/sQzm
         5YHOv9QjGF9oh7n7SkCv3+7UCE5VGP4dhDq0uY6DYZQRwJLs+hHm4Me8Pnd7hbOeysO0
         3TrY7XO1sYPcxEOR4Lw8w2xqnaNmEfbPrHKF/I5MrLW89kfHw/0ojzqxk0ax2w8xK469
         t2rA==
X-Gm-Message-State: AB4q+uERFt8YYWItNO5MJradHJbDvVLgnCG6359kmjUW+fe0tlIm3gFT
	u6u5zH2+x/fYXABgSJFFCUoiY+0KHCdKtZq056HEgC8WuVu5FGywfOwIw9vUVvp/SoPtnCNaVb0
	BjKEpJAz2P3cR402w/JjY7YKh5RyWReHWHTazstV9qmoJxSM8P91WoFXEeeo=
X-Gm-Gg: AZFdTZcrxUyWGsmeFJXfxD68RFGlCW0x+y/3/7R73ra3D7qmlFSPat0VB6cCTNeOuWe
	f+5qMqvA2He+i5GwvExdV6QiMw//LZMJ47QgtLpiZx5/6oc+y7lQwrNRYiauKOulseQefvRJDSS
	t0R1gtnZU8pApYStC8JNNlFfelQD45R1tf1+ytdPzr1ADmwEXGyQvA9ZHtfA6PToe8d9ixEYSmg
	Ye733Cr7RXtltQlq3CIMt48YCEy72Ho3J6kDU9mNJqdR8914MSa3QcIp3+Wkxt26Qg6xw88dPHS
	26TtGSTI4EU+JkIwPDDQZyLfVRG8Wu2UWwsLWpyac8SyHOFXACdZmHDFiRX1sXAcKErON5GZSuH
	oqNqPJwQunsL0OJHTCr0ZO4shgQHv0/vI4X1/F1mnF4WhZnrgAKkQDnba8f5xtkb0dmnj4knN
X-Received: by 2002:a17:902:f54e:b0:2df:90d4:7847 with SMTP id d9443c01a7336-2f1ba195feemr106311945ad.35.1796670337500;
        Mon, 07 Dec 2026 11:05:37 -0800 (PST)
X-Received: by 2002:a17:902:f54e:b0:2df:90d4:7847 with SMTP id d9443c01a7336-2f1ba195feemr106311415ad.35.1796670336960;
        Mon, 07 Dec 2026 11:05:36 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f3d10f2770sm16837865ad.59.2026.12.07.11.05.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:05:36 -0800 (PST)
Date: Mon, 7 Dec 2026 11:05:17 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Steven Price <steven.price@arm.com>, kvm@vger.kernel.org
Cc: kvmarm@lists.linux.dev, Suzuki K Poulose <suzuki.poulose@arm.com>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Marc Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>,
        James Morse <james.morse@arm.com>,
        Oliver
 Upton <oliver.upton@linux.dev>,
        Zenghui Yu <yuzenghui@huawei.com>,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Joey
 Gouly <joey.gouly@arm.com>,
        Alexandru Elisei <alexandru.elisei@arm.com>,
        Christoffer Dall <christoffer.dall@arm.com>,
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
Subject: Re: [PATCH v6 07/11] KVM: arm64: CCA: Restrict Realm memslots to
 the lower IPA half
Message-ID: <20261207110517.00001ceb@oss.qualcomm.com>
In-Reply-To: <20261204115725.45272-8-steven.price@arm.com>
References: <20261204115725.45272-1-steven.price@arm.com>
	<20261204115725.45272-8-steven.price@arm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2NSBTYWx0ZWRfX29S68UG9shhx
 p049rEgtg0Xj17FwmhiQT7bQsbi2kfa5LtqJG9hkD+L+723k4SUjYmOKK+E1okC+3TAVGcqE+Sg
 ZCUFNdbj4dpaC7EN58452TxhTOwX0TY=
X-Proofpoint-ORIG-GUID: lgQQmFfEA8JymiDx78XfmFbtwsRUBM-D
X-Proofpoint-GUID: lgQQmFfEA8JymiDx78XfmFbtwsRUBM-D
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b170383 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=d8koIlE_4gfH5wxemY0A:9 a=CjuIK1q_8ugA:10
 a=uG9DUKGECoFWVXl0Dc02:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2NSBTYWx0ZWRfX6arWLLS477Qf
 +avSC3Y4dFpzgDW34w2KRwe8dQU1BOWuH40o7eHmkHJKtk4dT4u5Gvwv9ORDGuhGII7E2xCfcTk
 UsMeEqqsjlGOASAjTKqQdzywYNRs49nOhWUy2ELLOsZSEkMZO0pQb3C+orJ7SwQaa5oUclhlWga
 o1ogd9/TFapPwEHriHNIFUZsZNsj2PKtxZ/9OZ3EtE0MLF/3D2OH+AOsBHTrbjGg1zas/BoFa62
 t6jzcoDMTJvemJRBgAS0TcdfHAxYnoNmDrW8FJDZPaec81p4Ocb2iFV900izkk8ZkzN0OgOW/Ek
 XfJ2QfmKjEIU52PywTarJ3vVYejZvn1DsQ/zjy1QFIkLXxQsxX1kPT74jKq/MZ+auqZGRkVYlYc
 lORuCecFHmA3wonYAPQLlMJSFoiX1EhUNQrHbAM/ynV/xSKYgyjlYhTKgqAK994Ty+J9s75yaxE
 yFWdP3HgSScpms+RV1g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070065

On Fri,  4 Dec 2026 11:57:14 +0000
Steven Price <steven.price@arm.com> wrote:

> From: Suzuki K Poulose <suzuki.poulose@arm.com>
> 
> The upper half of a Realm's IPA space aliases its lower, protected
> half. Restrict memslots to the lower half so a memslot cannot be
> created in the shared alias.
> 
> Keep the existing post-creation move/delete restriction scoped to
> pKVM. Protected VMs, including Realms, continue to reject dirty
> logging and read-only memslots.
> 
> Signed-off-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> Signed-off-by: Steven Price <steven.price@arm.com>
> Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
> 
With the change you've already agreed to + ideally wrap a bit
longer in the commit message.  

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>


