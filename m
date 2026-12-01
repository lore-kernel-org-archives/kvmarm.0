Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.185
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796146282;
	b=4DITSTuSKaXHYH7tbip766u/8vU6nCVPDkU1lYDWykgqco2u/ek5L0j0W+nP0qMa+6+p
	 YNWPKhMJ0zKrfRA6WbfNS6umwsrJEa+OTx2rUSb7EQg2R6LFoLu3VP4qX3dlSp5bYtYyT
	 bcJ/aJvbU5IPUg9UPQJ1NXz9lSNDmoM7DZpoByW7JdcBC+K0FbwvMHkXSDny1cfMBLZyS
	 zejljJdqJ265GNoSu9N1EE7dJOwJiW+xFowhqGMQpxU7xdtLdpVZxGayqtjFljlKbjD5i
	 LRzwzKHKxbGCNQB+kdIxDuxTzAqQrB8JtoMntbGSBbtu1ceS+d1CDWkdCt4Ngm6WBvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146282;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=ivYBvp9Gv7+800c5tCDgz7BzBUr5k3RDs2OTa9ifN3k=;
	b=IlkKmQ67t88ZMepwTPXYvuswxo3nEwhTno2suHoQ11CoHMpZFuD8mRJCC5V2HJSexSSc
	 bWibQ7IyMWU0r/eVMjo+xgSFb8ETNxBSPSJt2BvrRJ6T6NYTILlfCF84d16kXn8qQOJi+
	 JqcD5tO0JdtfKINToEHdaGnSq3pQuhS/GKcisS2wP7uEZq9JjVEaePnOUmxNXmBh/ZNLO
	 rzMOOxjbbPBvUGfGLrydVjUC/7RvQdvDfg85tDwLe7qtMOK8IkbIQ2VGCQNWt/IYL4paj
	 q5s41ryHqUiVwO6lVBE+a9qNygWLan7yUfOd3mYAvVpXtsN8HCrPdhGXPYy9F1C6ZHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CLbMMZIa;
	arc=none smtp.remote-ip=91.218.175.185
Received: from mta0.migadu.com (out-185.mta0.migadu.com [91.218.175.185])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD2C9606A327
	for <kvmarm@lists.linux.dev>; Tue,  1 Dec 2026 17:31:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD2C9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CLbMMZIa
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=V71PK3hcdhg1LksDh0RiWfFhzs8rXva+b+p+7ciwbKk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796146279; v=1; x=1796751079;
 b=CLbMMZIa1DGOFfIJ8vAqs4/8YsdLG61hCHCfyIL9dLxzKbaUb97G6GwtUcfdXnpbmjR++6P9
 zFm/FUjlBMP7vmOTbZDbSjBYVTlAxbIiR2EaUmi9TyYgg8BCvQVprpka8pJw9xorO5B96lzXr4p
 8rB5B7HqmeHOtW/nRTQYpXzs=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 3b3521dd4322849a;
	Tue, 01 Dec 2026 17:31:19 +0000
X-Mizu-Trace-ID: 3b3521dd4322849a
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c00d7ac49dso72359e87.1
        for <kvmarm@lists.linux.dev>; Tue, 01 Dec 2026 09:31:18 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFDVuBKleEVgGOCEm80pKgq91UMGaZOqjAixJRoia78ckDz20sgeY8g5y2DtPduYxgYZQbxtko=@lists.linux.dev
X-Gm-Message-State: APuU4Z+pyHxG6d3EUE0I5EJ9g1vjue35MAAsYzIPEzR/JZ6cy8fHxnMq
	gkiTsptZvuM+wmdz7YtfPcSaomPugX+KdmY6kSLRu+P7qaC1R7rSP3w1+1S+isa/ByTs4Ow0JNK
	nnVW2aDW2i37qqil/jzJcywt97teEa6Ijbwb2yaKJ
X-Received: by 2002:a05:6512:2557:b0:5c3:1a61:abfc with SMTP id
 2adb3069b0e04-5c31a61b5f0mr987020e87.2.1796146277656; Tue, 01 Dec 2026
 09:31:17 -0800 (PST)
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261201-vgic-rdist-index-v1-0-1a2264239600@gmail.com> <20261201-vgic-rdist-index-v1-1-1a2264239600@gmail.com>
In-Reply-To: <20261201-vgic-rdist-index-v1-1-1a2264239600@gmail.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Tue, 1 Dec 2026 17:30:41 +0000
X-Gmail-Original-Message-ID: <CA+EHjTxnt0kh8_kynbMT=XXpf6k6tD+_w-ZwVDUHtWKvRRtxcw@mail.gmail.com>
X-Gm-Features: Aa3M54qXWm93EVkNM5KI4JOsULXWsfmuTqd3m9TLdLx3Zux0F-Nkz0JrUkXaIjk
Message-ID: <CA+EHjTxnt0kh8_kynbMT=XXpf6k6tD+_w-ZwVDUHtWKvRRtxcw@mail.gmail.com>
Subject: Re: [PATCH 1/2] KVM: arm64: vgic-v3: Don't truncate the redistributor
 region index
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
> Keep the index of a KVM_VGIC_V3_ADDR_TYPE_REDIST_REGION attribute in a
> u32 instead of a u8.
>
> The index field of the attribute is 12 bits wide, and the redistributor
> region helpers take a u32 index, but kvm_vgic_addr() stores it in a u8.
> Indices from 256 upwards therefore alias indices 0 to 255:
>
> - reading the characteristics of region 256 returns those of region 0
>   instead of failing with -ENOENT;
> - the first region can be registered with index 256, and is then
>   recorded as region 0, although the first region must use index 0;
> - region 256 can never be registered, as its index is checked as 0.
>
> This was found by an AI coding assistant during a review of the
> KVM/arm64 ioctl paths.
>
> Fixes: 04c110932225 ("KVM: arm/arm64: Implement KVM_VGIC_V3_ADDR_TYPE_REDIST_REGION")
> Signed-off-by: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>

Tested on QEMU, running vgic_init in VHE and nVHE.

Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
Tested-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad
