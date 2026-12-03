Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304450;
	b=JT8wUaQrsXWReoOVXRdtsgPRdSI8aA/SVK+QH6WxMt1ia43zEO3a37i7jyBdNtYDEAHJ
	 FhZQPJFHZk5bOK93kQWNMStjbwGpjw4Mg/CXBlcDHMk1/F4+B2ouyEi5qAp4Ymnh0UajS
	 omPSSv/Oa8dKYKpDILppkjtRf6gPVbMaPzbgUuE6py65+i4qBEBqRIdquily6sldG2z53
	 ZwhBxtlDV03aB9VTQwSPLQ6a3OsvH887E2qpy0hE8Z8eO9VKco9DKFeNWgG/CANyML4aQ
	 u26d/3K8jjdMDuJA4FcMFhi2AxIBVsoJ39xtebEqLXOYSmWcWJhHoSKnGEveHz9ppJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304450;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=PNQR6NX43+8WvZs5yysmtckgABB6+rNeHM0uNv5sPuY=;
	b=hBSUuvp9HInXQFtbsXzVVlMOiLPKtNRzoG/ijScMSXLrUE/w4AYaRGsFzY4MriirYrTQ
	 pGrFPwiAmu74CjZSTux21FrTJEvC1zIQY25/3zeVas4PHutegK47Iu8kJYrI8B36s3QOk
	 QKWXbpYSZF3tGNztLk4QeEI3edy2t7pCk4N11do/QJYKQfLX8CaCpFim87NKxXtPwVQRs
	 hMgFXnk1dhc/3rkB2FnrXqW5PgSigygaJpIAmlR9cIz1O98TaJ3fZ4V5zqAXIPeswLoIr
	 MqfhBIOrtJXn3DilNH9UFDNZCVY/nbMB4F+8OTsYYlwmuPM54B6pzMBx5gohwsYiS8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AKbw34Kj;
	arc=none smtp.remote-ip=95.215.58.111
Received: from mta1.migadu.com (out-111.mta1.migadu.com [95.215.58.111])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51E90606A334
	for <kvmarm@lists.linux.dev>; Thu,  3 Dec 2026 13:27:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51E90606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AKbw34Kj
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=w4FyNqyGG3bQvOf+1OAjwSIXo/QCZutbp8hj4kXyps8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796304447; v=1; x=1796909247;
 b=AKbw34KjKvGQQ4qenQknkHZkuTD5Tr822aBl018xQ8jNsookfShEKl4zOGYMH/32gmLLFb0W
 NHO6n372Qa3zr/wlwQ8Z7B5sNQ+evsSPHX4zm4+y81aReYJFQ82dGJSsvc+uChKMpzoh9a+NsVP
 ywlelX3cyZmXcSarpiIsnEoQ=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 32b58359b3a39484;
	Thu, 03 Dec 2026 13:27:27 +0000
X-Mizu-Trace-ID: 32b58359b3a39484
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c00d7ac49dso7217e87.1
        for <kvmarm@lists.linux.dev>; Thu, 03 Dec 2026 05:27:25 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHKFU/RFXxmWQ8zjgElOvpS7/djKMY4eK0rgOvNBWPwC0Lr6z7NfLDL5Itzdbz6dpw9nL2yDMU=@lists.linux.dev
X-Gm-Message-State: APuU4Z+4tY24jw1xtLSNjyV0gB7ek/RWRVA2s+gN4Azok8AHUD2Cwukr
	rTy6MBr9nS4RW/O0XIi3Qz3JeoYx7zuKr1hDGlxBrpsokJBcOmUpKfK8krR4cukiIwVD/x/u5Hl
	IhlYznYmKo1/R2HLe/TV7L42SCa6V4I++JY28UxDd
X-Received: by 2002:a05:6512:b06:b0:5c3:6caf:669b with SMTP id
 2adb3069b0e04-5c37b2cff07mr117429e87.8.1796304444355; Thu, 03 Dec 2026
 05:27:24 -0800 (PST)
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261125153911.106793-1-fuad.tabba@linux.dev> <20261125153911.106793-2-fuad.tabba@linux.dev>
 <axFWzuGkaLuUajj4@google.com>
In-Reply-To: <axFWzuGkaLuUajj4@google.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Thu, 3 Dec 2026 13:26:48 +0000
X-Gmail-Original-Message-ID: <CA+EHjTwaen4fgbuFQ-P2M=EUUXuhH4DhGtZd8N-feS+ivy8krw@mail.gmail.com>
X-Gm-Features: Aa3M54qbAgs1_J-cMXqzVeZmQsAMOhwufY49O7HNdXkww77A5jgG_OSJNnHyTvI
Message-ID: <CA+EHjTwaen4fgbuFQ-P2M=EUUXuhH4DhGtZd8N-feS+ivy8krw@mail.gmail.com>
Subject: Re: [PATCH v2 01/20] KVM: arm64: Only allow ptrauth for a pVM on a
 system with full ptrauth
To: Vincent Donnefort <vdonnefort@google.com>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Steffen Eiden <seiden@linux.ibm.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Vincent,

On Thu, 03 Dec 2026 11:47:26 +0000, Vincent Donnefort
<vdonnefort@google.com> wrote:
[...]
> If we mandate both GENERIC and ADDRESS on the host, do we need to also update
> vm_has_ptrauth() to
>
>   system_has_full_ptr_auth() && (kvm_vcpu_has_feature(kvm, KVM_ARM_VCPU_PTRAUTH_ADDRESS) ||
>                                  kvm_vcpu_has_feature(kvm, KVM_ARM_VCPU_PTRAUTH_GENERIC)

I don't think we need to. EL2 masks a protected VM's vCPU features with
kvm_pkvm_vcpu_allowed_features(), so with this patch the VM only has
the ptrauth features on a system with full ptrauth.

> and pvmid_aa64isar1 to
>
>   MAX_FEAT_FUNC(GPA, IMP, vm_has_ptrauth),
>   MAX_FEAT_FUNC(GPI, IMP, vm_has_ptrauth),

That's already in mainline, as commit 50e9e6b6eb3d ("KVM: arm64: Hide
generic ptrauth from protected VMs without ptrauth").

Cheers,
/fuad
