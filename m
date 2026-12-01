Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.224
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796146395;
	b=L7LihwlwF+2b71unHrk1Skph0B0l6U2tZLwWKXSXbAJsH+GU1roke8n1eMCm6AzWjbKJ
	 Ozvgs/ipgNmUBrl5Cs9IByIZ++XFgmEPvk7P2QO+k7yqLIr4IFr6VnGHw20kWUkUS0z24
	 dhvHTyPjih+EUr38dYRsYAnNYSw0Gq4ytnTOlRBejV3X4gtdy3dU/DLe4TPx53DDcAlxf
	 +k0xERyNajPtCPUnhUBZb8QtlwPnHw0rWPMP0TakBYuHEzuYp62AxxieB3TBjnHG+aTe4
	 MIF5pqP2W9innGWvYrRdPa61omCQ5l9xeICBoEQh3kxFMZXUBSOSCiYj0wDlN+BN8tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146395;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=pAqRzrWUcvmLyIeM/f5+NC2/60LW5DJ9TQLKAz7E49w=;
	b=v/6VL8lS5Gd73VFTgMKXzCbgz3Gk+rJ06iNqvFcHcILyfphbu/q60Zc9bcMWQh5zEvzu
	 xamPJeE8NNBZQhO3ShsMxCnGQvwo2io0FLIb4Hzdwg8euWWUa8tw2cUbHPwoZ92YdX7SA
	 E4ZwtVyXpFVm7//4kTzpIdqixv2z48RDAVusur74q9z0BrVssPakkrUpAq4o61/sDiuOX
	 3MtsUb4T4HTlY9uyWh7W4F5Vi1zOZiZ+AycQ3FtGszejnDBKxkiurjeLD3khQh2fKhfNo
	 s7mUkFr6w/W0E+ASL1zXH9xjIY5eaGwVgNCu01udQoToHt+LGPd9ZZqwErflkoVKsng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=p864QHcI;
	arc=none smtp.remote-ip=91.218.175.224
Received: from mta0.migadu.com (out-224.mta0.migadu.com [91.218.175.224])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DC56606A32C
	for <kvmarm@lists.linux.dev>; Tue,  1 Dec 2026 17:33:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DC56606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=p864QHcI
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=pAqRzrWUcvmLyIeM/f5+NC2/60LW5DJ9TQLKAz7E49w=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796146392; v=1; x=1796751192;
 b=p864QHcI/PJ07pPmkEOSOoLOby4qJFI3GhQAIwL7h24t+OzynzWjdFP4wNu6mQFo1TplhUnK
 odoKGUugPv8FhhMR0sAKgZ34YoGDW+Kkg4LgGIkYwjuFZPrp3XhPsxH6Am/7cUlyanGXGAzA39+
 +lkeAMjgcbA/skvMrquWndSs=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 4c255b5235119b64;
	Tue, 01 Dec 2026 17:33:12 +0000
X-Mizu-Trace-ID: 4c255b5235119b64
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c144eb2f43so68226e87.1
        for <kvmarm@lists.linux.dev>; Tue, 01 Dec 2026 09:33:12 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGiRGy4UAeRIMlfAHnrtOZZtMZ2rpDXaThc7HzX1eXfP+AkNsFCfMdlT1j/S8qeBWiRPGFqhqc=@lists.linux.dev
X-Gm-Message-State: APuU4Z9T4nn+FB+ILIh4DoUIRePV2is0Xx5q5X+1e5NOYDP+v9n+UMAK
	uCgeK7YB50TsnsvkERrJ2yQe+tKRaQB7pKvkdYX+gz0kmhpYoYN7Vt00tvC5336WrrPGxYDLZmO
	lrIz1SwigQYSiEB7lHU3JZNrd9mdsnhmsHyj2wSle
X-Received: by 2002:a05:6512:1325:b0:5c3:48ca:9591 with SMTP id
 2adb3069b0e04-5c348ca9617mr449610e87.8.1796146391027; Tue, 01 Dec 2026
 09:33:11 -0800 (PST)
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261201-vgic-rdist-index-v1-0-1a2264239600@gmail.com> <20261201-vgic-rdist-index-v1-2-1a2264239600@gmail.com>
In-Reply-To: <20261201-vgic-rdist-index-v1-2-1a2264239600@gmail.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Tue, 1 Dec 2026 17:32:34 +0000
X-Gmail-Original-Message-ID: <CA+EHjTzvc6D43PkCBWAyo-X4W7=-WTK1VFJo9zdFncH7EaOLAA@mail.gmail.com>
X-Gm-Features: Aa3M54pN__OVCcjACT6HJpjXzOWbsfOaOmRWcsiQ-It60s4nXD_N3SkKwnxhUJI
Message-ID: <CA+EHjTzvc6D43PkCBWAyo-X4W7=-WTK1VFJo9zdFncH7EaOLAA@mail.gmail.com>
Subject: Re: [PATCH 2/2] KVM: arm64: selftests: Test redistributor region
 indices above 255
To: raffaele.tranfaglia@gmail.com
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, Joey Gouly <joey.gouly@arm.com>, 
	Steffen Eiden <seiden@linux.ibm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Zenghui Yu <yuzenghui@huawei.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Eric Auger <eric.auger@redhat.com>, Christoffer Dall <christoffer.dall@arm.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Raffaele,

On Tue, 1 Dec 2026 at 08:30, Raffaele Tranfaglia via B4 Relay
<devnull+raffaele.tranfaglia.gmail.com@kernel.org> wrote:
>
> From: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
>
> Check that KVM_VGIC_V3_ADDR_TYPE_REDIST_REGION uses the whole 12-bit
> index field: registering the first region with index 256 must fail with
> -EINVAL, and reading the characteristics of the non-existent region 256
> must fail with -ENOENT. Before the fix, index 256 aliased index 0 in
> both cases.
>
> Signed-off-by: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>

nit: you could also test the third case in patch 1's message,
registering region 256 once regions 0 to 255 exist, which is the one a
VMM with more than 256 regions hits.

Tested-by: Fuad Tabba <fuad.tabba@linux.dev>
Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad
