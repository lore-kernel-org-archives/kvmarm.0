Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390529;
	b=od4AOPYY1rOoaY0WUQw3bpWN1lMs7Q2ejJ4r3hyAMIxMb6htG6G7fBgqC6rljXx3xa4o
	 /yveyD6LOP4EGCU2C/A7q6kHhEHdSOW1pHYBwLuWi+SN1LupK3n488whwGy1haoL3Cwha
	 HPVp9fEovoXd8RV7pQb3z+jbkWiEUZnSRIalFg2u1NWFPZGPSVT6S64vMA5/E5HrxA9DE
	 n+JxbXZ1P2qCsdiT6Z/vqUZAa7Yr/DNyIchk9Ug/DVr+rpcsWO5M/m4k34CvDDLBrBiwd
	 UU+YlImWJ132WwRl2bVOzbreo+KRsOMWOkrdwGLZ2411obr8oEgoRCjecIEiaRbiQvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390529;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=djRi90zJqrTpE1/kmuMRgpynykkKAh9kcb12wouX6yQ=;
	b=xQ736Sdj8aHqWZqBOqIn7FCK+dcafaZhY+oCu+cCK30dV6BMJ/pSY+H8w4PautUzrkUG
	 LfPqV6WAiEAT+jrsR/aPxjpmKIyNozFG5BaBc6iEkhCLWxyvL7QaWNbpLxuM6orHLfw6y
	 gnVkzm5BFybeZQGChlDYi2fsElKBQRvkOcASIqu6r+2T0Yq1leNkiheFpoQLINcgdvnY4
	 h/j8dhwL5HAeCHnYNKlHA2Few5uSNf8LdhDeCAiggtxEi2qDQYSdJspSSWFzWGjK/VixV
	 A/0gUoixGi6+jMBMYzQTPxbYlcVLLI1DQqv2ZJ6VwADQYH5BCikT32nZCLZM6RavciQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="at4/20pV";
	arc=none smtp.remote-ip=95.215.58.227
Received: from mta1.migadu.com (out-227.mta1.migadu.com [95.215.58.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07F62606A33C
	for <kvmarm@lists.linux.dev>; Fri,  4 Dec 2026 13:22:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07F62606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=at4/20pV
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=djRi90zJqrTpE1/kmuMRgpynykkKAh9kcb12wouX6yQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796390527; v=1; x=1796995327;
 b=at4/20pVm5HHnyqE9rln9SKUva0OgZeCRMSXATwFVy2MALdeaCA2y6OI7+ZIYWkeFlvol2bL
 t1FR0Rj0RPUVBrfv3TsGF4rvuFxbzFJ1ehNfzQRIPlDolS/p4PJ19oKUU+lCC6Gl22gbbdZ3x69
 zlR9IfybDV7RpHEmsXwJrOac=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 4f31d4f048f5985d;
	Fri, 04 Dec 2026 13:22:07 +0000
X-Mizu-Trace-ID: 4f31d4f048f5985d
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c144eb2f43so6202e87.1
        for <kvmarm@lists.linux.dev>; Fri, 04 Dec 2026 05:22:02 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHaUMYTtVJ40Hrvj0AZHZfZMjDuBDfVKkkavIuI3fevmIxO6rMwbdTZDdqDIVU2gohbkYjUsic=@lists.linux.dev
X-Gm-Message-State: APuU4Z+LTL4nc0YbDglBVg+IPQKgTX+dOGV/VwEWcNx5brYp1G1x3bYE
	OMrMi4yiLcGtPI5HAKFnwo1LvLaT+UHnav6SxPHnpEC3L7dneDHw/0/bK9S0zgkQVt5Pi/pRpc4
	n1dZtzVQhVRzv/FjKLTwuXdLhBSpRDkZyNNqkH34a
X-Received: by 2002:a05:6512:39d4:b0:5c3:6c15:d7b3 with SMTP id
 2adb3069b0e04-5c38536ac5dmr46010e87.7.1796390522128; Fri, 04 Dec 2026
 05:22:02 -0800 (PST)
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261204115725.45272-1-steven.price@arm.com> <20261204115725.45272-10-steven.price@arm.com>
In-Reply-To: <20261204115725.45272-10-steven.price@arm.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Fri, 4 Dec 2026 13:21:25 +0000
X-Gmail-Original-Message-ID: <CA+EHjTwcm66yCAQW5OX0af+kVX9Nt_g1G7s17k81yDtp5i5e1g@mail.gmail.com>
X-Gm-Features: Aa3M54oH8VtvBwKQZcvEzvgndMYxUCYPMNjP6GMoYf7GuRTt2RujEIOe_OfRxpA
Message-ID: <CA+EHjTwcm66yCAQW5OX0af+kVX9Nt_g1G7s17k81yDtp5i5e1g@mail.gmail.com>
Subject: Re: [PATCH v6 09/11] KVM: arm64: Select protected VM behaviour by VM flavour
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, 
	Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>, 
	James Morse <james.morse@arm.com>, Oliver Upton <oliver.upton@linux.dev>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Joey Gouly <joey.gouly@arm.com>, Alexandru Elisei <alexandru.elisei@arm.com>, 
	Christoffer Dall <christoffer.dall@arm.com>, linux-coco@lists.linux.dev, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, Gavin Shan <gshan@redhat.com>, 
	Shanker Donthineni <sdonthineni@nvidia.com>, Alper Gun <alpergun@google.com>, 
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>, 
	Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Kohei Enju <enju.kohei@fujitsu.com>
Content-Type: text/plain; charset="UTF-8"

On Fri, 4 Dec 2026 at 11:58, Steven Price <steven.price@arm.com> wrote:
>
> Use the VM flavour when choosing the stage-2 fault lock, fault memory
> cache, pre-fault policy and ptdump visibility. This prepares these paths
> for Realm VMs, whose stage-2 tables are managed outside the host.
>
> Move the VM flavour helper outside the nVHE guard so the shared
> fault-lock helpers can use it.
>
> Signed-off-by: Steven Price <steven.price@arm.com>

Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad
