Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917094;
	b=v9wr7FPhQMB8TJwNF0w57ZaffPax/SsFjNIR/NhODd3Y7LA/NnOgF1l5J70UFCORuMal
	 wtcAeMYTzzvlDe2coXJ29zD115mlgy3StVap6xOw7btxkWOriJ80ND+3qCm95avlE365z
	 DDUgFbV7dkcB7189wgsLlajkVTWve7UwMjhEyPt4QneZ5eYpq2VOsACIKsvD/ky87X5aa
	 DMXXiSarYoUAIeYmcWWyS+YpYKEzq6t92KSX/CuKh7TQOdWuulChVDsxNkHbQ1K20uOA7
	 n33eipsIYvota2GFI+akn3V2qtpC5HQ3UdWt/H8mlvMQTu5cV8cgSuuidqw2odEsjiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917094;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=ps2EKE9dr6anmWEvbvgLkatjIfKu5MZ98nF6+z/h6ds=;
	b=o6J9G8fBgAKIer8WnxNrb2IRx/IQ/VNdNtn/k2PjFkK6yuOCUDcnqDvTSA14TJctxfCx
	 qTODO7whgKmQt8hWBNVMvM+r6aRRRDBzx7AclqwyF5s69ihuao2qXNosIN9hSom+qT6ea
	 iO9+cir/q8HtemfpuBKGn9mgHCDkMPXDABcS2/dz4EP/MOsdUeQEj3Tjt7KyYIyt69DDJ
	 FtFY7Ssw7BECyQfu6yjk/PILrsUsnhDzgeJdDd85GEPxaVdXaowZYSPRmK1jQYmjjIspO
	 yugt/yLLM8MLhrG/2fuKOoUEJYWD6u8ZtbI7axZoACTLnNE0wg3ju5NaFLikj4ThQmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Yz6X6qt+;
	arc=none smtp.remote-ip=91.218.175.193
Received: from mta0.migadu.com (out-193.mta0.migadu.com [91.218.175.193])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 122A7606A31D
	for <kvmarm@lists.linux.dev>; Thu, 10 Dec 2026 15:38:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 122A7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Yz6X6qt+
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=lmxu63FWp3XPAHXwXGVodKkeBBNWXr3e8+BiSZ9o540=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796917091; v=1; x=1797521891;
 b=Yz6X6qt+nS8ZE9sWyLr1jkgngo0Hbz7KfX4zVKCm9SZQQ/uNSV5y3wX2Jhk5cES3yT5RbDS/
 rlNTuxOAdwMWvj14nLYKXvD28CwW4uzdHQ5IGNJf3X4fdvWvugG1W0l9Z6wBms40DsdRrFqh3hk
 zhY6LS8ZIq4qCS7eN5T8EEtk=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 2067fe4ca766bccc;
	Thu, 10 Dec 2026 15:38:09 +0000
X-Mizu-Trace-ID: 2067fe4ca766bccc
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c35549daeaso9414e87.0
        for <kvmarm@lists.linux.dev>; Thu, 10 Dec 2026 07:38:09 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHe23S5cz8JO4Kb2IM9Z9zBoTFYM1M5rZqeVBert57ALIKhk7avng7E1jpOI+IxR2uBSXpJlLg=@lists.linux.dev
X-Gm-Message-State: AB4q+uEy2h4EjdxSBNuwIpVuKxAEWZ5CSBMkXR2Vj7m8h1SyodsVZvRC
	Uc+Wpb491ORLXp3S0U/SyP/bWS/0f+p0c+8H+0GISXG+FiaO1ym+dqRzFU4n04vf7IEXf3qol4x
	BFNiv0lbrdJJ7wxWvf2H2BsnksmO+SmdzbuK5P3mb
X-Received: by 2002:a05:6512:a8a:b0:5c3:858a:6fcc with SMTP id
 2adb3069b0e04-5c4e997f034mr95003e87.29.1796917088767; Thu, 10 Dec 2026
 07:38:08 -0800 (PST)
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207142851.3709151-1-justin.he@arm.com> <20261207142851.3709151-4-justin.he@arm.com>
In-Reply-To: <20261207142851.3709151-4-justin.he@arm.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Thu, 10 Dec 2026 15:37:32 +0000
X-Gmail-Original-Message-ID: <CA+EHjTxV0WpkBaaTCQ1Smbhx=m31Eu=dhQ1pVJhCFY0vnXPRmg@mail.gmail.com>
X-Gm-Features: Aa3M54peUTKjEVvCo3OOdci8NIObjUJo_GVUAUCRWpEjbfRLEKKRhyva5oWVVPk
Message-ID: <CA+EHjTxV0WpkBaaTCQ1Smbhx=m31Eu=dhQ1pVJhCFY0vnXPRmg@mail.gmail.com>
Subject: Re: [PATCH v4 3/3] KVM: selftests: arm64: Test pre-first-run
 KVM_PRE_FAULT_MEMORY and KVM_SET_VCPU_EVENTS
To: Jia He <justin.he@arm.com>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, nd@arm.com, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>, 
	Sascha Bischoff <Sascha.Bischoff@arm.com>, Lorenzo Stoakes <ljs@kernel.org>, Dan Carpenter <dan@pereq.eu>, 
	Yao Yuan <yaoyuan@linux.alibaba.com>, Wei-Lin Chang <weilin.chang@arm.com>, 
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Jia,

On Mon, 07 Dec 2026 14:28:51 +0000, Jia He <justin.he@arm.com> wrote:
[...]
> 2. Pre-first-run KVM_SET_VCPU_EVENTS: all-zero events do not trigger
>    early init, while SEA injection with NV_frac=0 and RAS hidden masks
>    HCR_EL2.{NV,TEA} RES0, commits the SEA to EL1, and runs the EL1
>    handler on the first KVM_RUN.

With the change suggested for patch 1, could you also add a case that
injects an SEA into a 32-bit EL1 vCPU before its first run?

Maybe you could also add a case that calls KVM_PRE_FAULT_MEMORY with a
signal pending, for the -EINTR path from patch 2? pre_fault() retries on
EINTR today.

Both could come as a follow-up...

As mentioned, I tested this patch with that change, and it passes.

Cheers,
/fuad
