Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796283578;
	b=X4IBt4tMUtR04zzMexE519Xry0/1Jq3kjejRAI1ssMRQ7yk1MYhzpGrsj27+nSwn+Lrf
	 5PKlUBzhOfDnRDWxl/8dxfE2IWNewtbe74uRbLo/2xitwrKGwcjKdF8VgWxt1nF6OluiK
	 PVJ5bbm4GIrm8AqA+JcADXjHnYS4EMDDnRRgRlz+px3Fcwv9WZe0fjVdlc0RllD8hG9w3
	 0qieehUrOcQTZuglLe55nRYJdj69ObJnbmjJR3tOdgE81RTpkDM/+qLyqPU9NxYWfKt3e
	 qF8PkQ3uuz+I4TkXMyWQibdALGxL3NpuBIQadpFOUOtbkE8/sJQz2YR0yxV4ntxAzeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796283578;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=a/cD/xig+LH8Zo+LxyLFtKfv7lQxtIeXyxNFWYWQswA=;
	b=FJFAW6mNsMODbp5wagk8zpfL5r5zwsDcldxzittih2FYQWD3fFi6CRam54ATq47JXJlh
	 uxtCjbVYQXV6+eSzIS2B20qsie411sjUn6BToSxjEMJP5IER3WAemQ+Lt0Iyi9OfNT5Le
	 ih6StqATeVjXsjxx3Z+Znpzn+y7ToSUBK5ygMZPWSE4AhWGH8Pwg1CU1Kqio1Uegk+1Oz
	 69aiYqzO+4XfczpyP7gK7zmh2xPgQu9FpIIS0Hx4BNuLc2mjkL5vKEnzqg5ZaYtJUk5pl
	 rWM6yRoyGo+Ei55PHOF8RY8gNwZKSqbhdJd6nLmGfe4exL3SripZ2MRuOfxBq90JT4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=P6+hBBn4;
	arc=none smtp.remote-ip=115.124.30.130
Received: from out30-130.freemail.mail.aliyun.com (out30-130.freemail.mail.aliyun.com [115.124.30.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48F3D606A322
	for <kvmarm@lists.linux.dev>; Thu,  3 Dec 2026 07:39:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48F3D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=P6+hBBn4
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796283574; h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type;
	bh=a/cD/xig+LH8Zo+LxyLFtKfv7lQxtIeXyxNFWYWQswA=;
	b=P6+hBBn48Kt82xU4xiYH3eclvX1XdB/vuRslPdbI1RfE3AFXPUidJAVMAzO981n88VY2QTACUiD6bbTrDt7HLXcITj/zjrL3FPdGEvBjUsEXtgAmcUgLKzruuefCiKwbsovPHFh+Zyh3a1XqJnrEOxUH8ALOWSsFOAose8MOd8U=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R211e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=yaoyuan@linux.alibaba.com;NM=1;PH=DS;RN=20;SR=0;TI=SMTPD_---0XGDQeX1_1796283572;
Received: from localhost(mailfrom:yaoyuan@linux.alibaba.com fp:SMTPD_---0XGDQeX1_1796283572 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 03 Dec 2026 15:39:33 +0800
Date: Thu, 3 Dec 2026 15:39:32 +0800
From: Yao Yuan <yaoyuan@linux.alibaba.com>
To: Jia He <justin.he@arm.com>
Cc: maz@kernel.org, oupton@kernel.org, fuad.tabba@linux.dev, 
	joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, 
	yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, 
	pbonzini@redhat.com, seanjc@google.com, shuah@kernel.org, 
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, kvm@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH v3 2/4] KVM: arm64: nv: Inject an SEA when the VNCR walk
 cannot set the AF
Message-ID: <jyiy4texxry42hupqiqhgfbikhjwcoulp76hdb2jho64gy3z7b@2nesaw5ni2s2>
References: <20261128011447.3588988-1-justin.he@arm.com>
 <20261128011447.3588988-3-justin.he@arm.com>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261128011447.3588988-3-justin.he@arm.com>

On Sat, Nov 28, 2026 at 01:14:45AM +0800, Jia He wrote:
> When the guest hypervisor enables hardware Access flag management
> (TCR_EL2.HA), KVM's stage-1 walker sets the AF in the descriptor that
> maps VNCR_EL2 with __kvm_at_swap_desc(). If the descriptor is in a
> read-only memslot, the update fails with -EPERM and walk_s1() records an
> SEA on translation table walk in the walk result.
>
> kvm_handle_vncr_abort() does not handle -EPERM. It neither injects the
> fault nor maps the VNCR page, and returns to the guest. The guest takes
> the same VNCR abort again and never makes progress.
>
> -EPERM can only come from this AF update. The VNCR walk uses the EL2&0
> translation regime, which has no stage-2.

LGTM.

Reviewed-by: Yuan Yao <yaoyuan@linux.alibaba.com>

>
> Treat -EPERM like the other walk failures and inject the recorded fault
> into the guest hypervisor.
>
> Tested with the selftest added in the next patch on a Neoverse-N2 host.
> Without this patch, the vCPU exits about 1.3 million times in 5 seconds
> on the same VNCR abort and makes no progress. With this patch, the
> guest hypervisor receives an SEA on translation table walk at level 3.
>
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/all/sashiko-outbox-230439@kernel.org/
> Fixes: bff8aa213dee ("KVM: arm64: Implement HW access flag management in stage-1 SW PTW")
> Signed-off-by: Jia He <justin.he@arm.com>
> ---
>  arch/arm64/kvm/nested.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
> index 08582fbc09d5..523d71d4df13 100644
> --- a/arch/arm64/kvm/nested.c
> +++ b/arch/arm64/kvm/nested.c
> @@ -1743,6 +1743,7 @@ int kvm_handle_vncr_abort(struct kvm_vcpu *vcpu)
>  	case -EINVAL:
>  	case -ENOENT:
>  	case -EACCES:
> +	case -EPERM:
>  		/*
>  		 * Translation failed, inject the corresponding
>  		 * exception back to EL2.
> --
> 2.34.1
>
