Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796298454;
	b=J3Lz6rVQKbjH8eumFK9uH6iZlruS3ETmFElwnqkU/ozboO65oA2uiCEefdGbDRz/GogZ
	 p1JW7vFfip3zdMq08hGPA2E+HAP6PFrufd7aHvUTSysmzkabVxZ9FBjuYCrZjKF3nftQ0
	 uFupev3v+FzbLVvteX9rtsDgg2+kH4jsD7FClJh8j8lyGtdz8XQ5M7AumOwYryDputFw8
	 nZ+kK6FeZALK8zFyOIIzLLvDpPHRdSNXeOm9CDjlbo4q7gxfSiSARSIaoN3FAqLHq1UE7
	 cxkwxMxbkc80KsTncaDsfIDm4s7R7/Fr9XqBy6BrVq8o6yTswuMHbv7gLxD3FZSayDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298454;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=g5QjF0kF00Y0VtakanoG15q0aPwmBLg+tmpx8qrtLik=;
	b=vWsIm4IV4pJkA9n5Lk830wrYkSlHbkmi3cGWbM97FlUhcqF+HDwHH5GYhF13T5y3e1LM
	 NQVtG5Z0JhuTz5gmFBqBB0eCQx/9oK9KfKUyBtMSMBslTjzeYg/HMmLabg4vTmxPWl0h5
	 OJ7ylZVYoQPolUAa+Ys8Vko7QR8JALUO7SsocYoPbYulLBdu0HlLckhtTjfzK7wqkdQ9V
	 pkJ8KgfPWJR14vPiA5xgHYjp3w8sy+hGIauvgVvLf3sU7HAY+XHTSU/y2G54T5VljRa8W
	 dZ7bUAZjGSErqL/TPkWNiwGQUG+LATCzDpQUiIgfTU8BoS/9/OYKyQqK6OKPuPwp6VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WtwntaAp;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67913606A32C
	for <kvmarm@lists.linux.dev>; Thu,  3 Dec 2026 11:47:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67913606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WtwntaAp
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-48e47347279so8778254f8f.1
        for <kvmarm@lists.linux.dev>; Thu, 03 Dec 2026 03:47:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796298453; x=1796903253; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g5QjF0kF00Y0VtakanoG15q0aPwmBLg+tmpx8qrtLik=;
        b=WtwntaApounU2w0c1YcJAx/KpjPjxU4ljX2iQEso3+QuYWPwrWCQ2PK3jfDVUJ+5Rq
         3Sm6eeMWuGbWXeHYWz4B7b2gR1zTMyhUxXsBAFHEWDrTgKTKhh+BBwh0YjKJjXovdlDJ
         izWF5KePglJ5aX7GfDVuhBN/jvDGJfDXeOAldkewCZFuHsvn4I7se5pl/ErwE4ngpb0d
         WMozzAfcoK7/bflnQ8ihptCwo40w6MXdWLR6MUCqNpiJj5p4nWMXmwDcOpXNrtFWuHQT
         dpIG0LAM9TmVhntdyiY5tms5/S2TVmHyMnjox7LstO/MFNV384V6fnFhs3eFIpyECTxr
         +UNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796298453; x=1796903253;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g5QjF0kF00Y0VtakanoG15q0aPwmBLg+tmpx8qrtLik=;
        b=pRtYU18dMu2zd+0oe1OqyJQwdlkBlCqHv2aCaIYUo+bdlnJh7ekF73J5KFpFT34kZm
         +6YkfIyxrNPGALVrqL+n9TR6KIHxdtw7YEKQB3t1zzBcLP/fo90BYXAenVkQlGKKLg6e
         OobSCIn0Rk6ycEVXpCaBTwHfaO+5/hymQy51GZ7FQX+834yjh+ouY9qghV36GkFVzKgK
         SqvYRg2IyNL1jh5vuEEd5YDXPr54ny1KeH1xkTn2xc71z4kBjecM9dqF6wltJ/URJl8E
         PlnJ2fnmeC1lipUq8Rs98rnUg5k/nwew6FhPZ5yn+qowIE32Ef8BCdNVjRT6odVgmy99
         IXQw==
X-Forwarded-Encrypted: i=1; AL+hErG7c9xX8HHZ66IEt8XL3b2YfaMW7FpoVfY1E4JNOziv9iMRNdqncMndx7H6Ogcyxf2heCmtnp0=@lists.linux.dev
X-Gm-Message-State: APuU4Z+dOSp1RifmPiTBt/KC/CNzRRkfNzKS8BDAoydnspVopj0h/hcX
	6ntcY2mPGi5ZQAK5Om53YowJAgYC3qNeqwIIZeqnFhj+TjjZUpVZ7xMFzQC8BgbCfw==
X-Gm-Gg: AZFdTZeTp0IXgLIwQji1+wH8VtI5PdTamm7G/rhuekImsv0vqS1nSBjReEl8LjDyd++
	LGqOqSR50GBo3Oq6l/bwiQWKsKmDoioGySLWh8aIEmtnna1vAkPE/J+qis1tg4A5vXL2/MannZQ
	5B04ayDEhKgaoVldOKcmVzav7mIAo6ChEuJRfPkmeFF9R+3bzr3F75Yposs2TWIMg0G+5pNBhP7
	NfufJq/UoO1DRmc2UMNt8Wv91/EeWCIrWHZ1pHQgDWezoOrDeJatCkYUSULoyYXdi+BjsgfuCCg
	xPGjckkrLgtycxciytoYZvmtU3XZeiTM95l9TCJf9VavEDlGtnfxcR2ZoxnHTYS+dWZvU0muumT
	Gke/o20aOSqw4XXgfsG4ecYL1WsQJo0mfJ7YVbw9GoYjo0Kr+xOo1J3uGP+V4ySuUKKiijbl3Me
	sIHhTS7vlXYVWJFJDn8EF7rOUJqV88CZL7Vrpr7L449HFKPYCrQ0t8sv1VV26mhi5VruQcmpedX
	ZMp5BBT7enefXYy3DVo0OMADXk2x208tIpqG0klv+LRUG4VzBBZ8PGBHnZCunNVAEFnT6WczypN
	7LB3nX4kMmP2zY5o/eJd3k1FcDB5fP0i2p1KDvY9+Syx3wsRteN/d9GHhkDJ37+eEy165QuSGJa
	D24dsB3N67SR5ewQaDpaR
X-Received: by 2002:a5d:5d08:0:b0:4a6:4f91:284c with SMTP id ffacd0b85a97d-4abb83116bdmr98419775f8f.51.1796298451061;
        Thu, 03 Dec 2026 03:47:31 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf685asm86818520f8f.20.2026.12.03.03.47.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:47:30 -0800 (PST)
Date: Thu, 3 Dec 2026 11:47:26 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>,
	kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Fuad Tabba <tabba@google.com>, kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 01/20] KVM: arm64: Only allow ptrauth for a pVM on a
 system with full ptrauth
Message-ID: <axFWzuGkaLuUajj4@google.com>
References: <20261125153911.106793-1-fuad.tabba@linux.dev>
 <20261125153911.106793-2-fuad.tabba@linux.dev>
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
In-Reply-To: <20261125153911.106793-2-fuad.tabba@linux.dev>

On Wed, Nov 25, 2026 at 03:38:52PM +0000, Fuad Tabba wrote:
> EL2 allows a protected VM both ptrauth features whatever the system
> supports. An id_aa64isar1 override can leave a system with generic but
> not address auth. EL2 then doesn't trap the guest's key accesses, but
> it doesn't switch the keys either, since the switch is gated on
> ARM64_HAS_ADDRESS_AUTH. The host can read and write the guest's
> APGAKey.
> 
> Only allow the ptrauth features when the system has full ptrauth, as
> the host does.
> 
> Fixes: b56680de9c648 ("KVM: arm64: Initialize trap register values in hyp in pKVM")
> Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
> ---
>  arch/arm64/include/asm/kvm_pkvm.h | 11 +++++++----
>  1 file changed, 7 insertions(+), 4 deletions(-)
> 
> diff --git a/arch/arm64/include/asm/kvm_pkvm.h b/arch/arm64/include/asm/kvm_pkvm.h
> index fd042d2b54624..155ac35069245 100644
> --- a/arch/arm64/include/asm/kvm_pkvm.h
> +++ b/arch/arm64/include/asm/kvm_pkvm.h
> @@ -76,11 +76,14 @@ static inline void kvm_pkvm_vcpu_allowed_features(struct kvm *kvm,
>  	if (kvm_pkvm_ext_allowed(kvm, KVM_CAP_ARM_PMU_V3))
>  		set_bit(KVM_ARM_VCPU_PMU_V3, allowed);
>  
> -	if (kvm_pkvm_ext_allowed(kvm, KVM_CAP_ARM_PTRAUTH_ADDRESS))
> -		set_bit(KVM_ARM_VCPU_PTRAUTH_ADDRESS, allowed);
> +	/* Without address auth, EL2 doesn't switch the guest's keys. */
> +	if (system_has_full_ptr_auth()) {
> +		if (kvm_pkvm_ext_allowed(kvm, KVM_CAP_ARM_PTRAUTH_ADDRESS))
> +			set_bit(KVM_ARM_VCPU_PTRAUTH_ADDRESS, allowed);
>  
> -	if (kvm_pkvm_ext_allowed(kvm, KVM_CAP_ARM_PTRAUTH_GENERIC))
> -		set_bit(KVM_ARM_VCPU_PTRAUTH_GENERIC, allowed);
> +		if (kvm_pkvm_ext_allowed(kvm, KVM_CAP_ARM_PTRAUTH_GENERIC))
> +			set_bit(KVM_ARM_VCPU_PTRAUTH_GENERIC, allowed);
> +	}
>  
>  	if (kvm_pkvm_ext_allowed(kvm, KVM_CAP_ARM_SVE))
>  		set_bit(KVM_ARM_VCPU_SVE, allowed);
> -- 
> 2.47.3
> 

If we mandate both GENERIC and ADDRESS on the host, do we need to also update
vm_has_ptrauth() to

  system_has_full_ptr_auth() && (kvm_vcpu_has_feature(kvm, KVM_ARM_VCPU_PTRAUTH_ADDRESS) ||
                                 kvm_vcpu_has_feature(kvm, KVM_ARM_VCPU_PTRAUTH_GENERIC)

and pvmid_aa64isar1 to

  MAX_FEAT_FUNC(GPA, IMP, vm_has_ptrauth),
  MAX_FEAT_FUNC(GPI, IMP, vm_has_ptrauth),
                                 

-- 
Vincent
