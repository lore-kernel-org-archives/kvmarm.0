Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592888;
	b=AlglJngIqmYG4I2xUzR4vpNDqFJXN3yIcsZoR7/pydU9zhCwsLY/R2aJQIKUIJ9wuy/6
	 fNT/ctOpcoQxiA+JJQYus37OFZ+SHi/3Q4A+qe88iGwUTo5SBdLJgcNeWMT76JZu/LkBc
	 qODjPJmexzsAhYQwjyWFVxCEkL2Zggz+avF1mYutfyNNFXNH/N6zMOTuki8cFf3dXsfoB
	 SMjg5M4P42cQiOS1KolVRwan3YwfkXxt2WFV6pmblnmr/PYyd+x+LzfUCga2cbYyIFetp
	 YMBaM4qMl5vON9XY/gaeZQgrcgAOImfSWX0YV+MNv53Io+lWdLke8LqOshV+AiESNHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=12VR1bDQV1hb4rm3GvX3wtqe4vvhiwA901o5RDWi6x8=;
	b=v+FkVhGsxrvCN/cRhOEepPNVAm3OQmIqXLCmOavAjtL9xYvmDKgGksRnqzaU0gRJcqO5
	 c8JdTptejKerxhqSPrdN9HBu+gpDB7kg/bPgII9zXrHjy3E53zKlKwEhcIGYszuWlX0yA
	 Igy3aFCGpD9/AHL+1X4g7iM99PMthhN/1MnJ1Wf/+/xUcVW68STW43Ov8OaRdvY/wo/Xg
	 YjtdpmSnJdeER9FwQHOfhjZJU5UxYgLVdh3jOqUrP/2nFBnViMBebHvAL5E/wjUUx+xim
	 LSR72wowhuMMdC2n7nQHaaU4lF/y56WAS8d9Zjc+qhbdaytm9o6/4GODJlSji46ycGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=VnKI7bgM;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D197606A32E
	for <kvmarm@lists.linux.dev>; Fri, 18 Dec 2026 11:21:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D197606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=VnKI7bgM
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso1481804f8f.2
        for <kvmarm@lists.linux.dev>; Fri, 18 Dec 2026 03:21:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797592887; x=1798197687; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=12VR1bDQV1hb4rm3GvX3wtqe4vvhiwA901o5RDWi6x8=;
        b=VnKI7bgMD9JMnjQcdgetKl41GhisxLKCQTCzoJxDgG3jCATHsjk6CAYYTicGPq0IM5
         6NS1RZpOfR7E1wKvSYNYfgKRLMFVuFizRUGpB/Es1anKXXGEIW1TLlZxX+r9XLcffy7r
         SuYbj8+EB3r8Dtpex62zaYfdB1Xa76DWcsRdpi5vk+oxzxL/dbgjrvBVGouMo1X/5IsY
         v2WrmnnAiaRoXF/WKvy7z9IUdlNMhtBiENekiVRcKXxy6DpXk4k8gjfWybj1NmnybHsM
         Xc/1wR4QacHTnyijcHi1GF192ZUp4ULJqx/62f5wg1cUCHMt4STakLtRJUkj2LFoW8Gn
         fU9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592887; x=1798197687;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=12VR1bDQV1hb4rm3GvX3wtqe4vvhiwA901o5RDWi6x8=;
        b=pWzomwsolHT/VKpKPdSzJmbEEVbkmjK2q+mQ7xSxLJln8j9mCrRXKV2sm6ibwHwInF
         MOckqtIQuDGQCbmYeGBRhHsbNRdeIZenvFD9xU3Fle/qxF5S8Bl1wTtuZ9NWHq34JYRp
         GFKsCVhPTfX9InO5vzeApSrDgSpl6uy9Nb11xzDuVieY8BpO2AWKNjuJ9OtbFUb2/tvC
         JT8cOVub5O55yzdRky7i6KwpeWA//vc4Qi7S34Zei6UvkxcU9brI3hgdGzunAq3CxqC3
         hiNcQDfhLvAp5PVTDO3IzRcCOB5ya0f8ms2hmJAkdA8bwJpWx+THrSpp43L24IAETKum
         uR8w==
X-Forwarded-Encrypted: i=1; AL+hErGtp4DWsDGQIYbbimGKZnKblc8QOk649GYbqobxazWaWtElK8qeYxuI7nwUcsbTUmtUqbfwXzI=@lists.linux.dev
X-Gm-Message-State: AB4q+uHWyvx4bznCAnP2x5ExUwtqx/GUc5RzEKfEqT5qPxYlzY84xaNU
	v+VNBI5O4vJVakEW4WkZyVBoBCk4upVU9SD33LLJbME02Phxuh4DZxete152JJ//TjA=
X-Gm-Gg: AZFdTZf0R8lvE76ls+rxQHVq15jx0zSlPQdjXzZa+RJTbi8FLUakVNhSUyiQvo81SQD
	nR5+rSn3r25TXaw4wfv1G2lg2gLh/ugFMZHtSXL2e1ihGtvwRMK74CdlZtVe8rZgaaDzahLU7mx
	OWTrYypQ4/3DYPpSYj9tVejiLsnQECNVnUo0dDGETz1Uh39McankZpyQZuZ3X20PxPqTivsIIl7
	6WGspzlV2pjhEnk/GIYFGiIOG0UwkZWV4BJ0LToeHTZrx1Ws2UK+I6VZxJlpefTjLL/JN7+c1hJ
	b823QVpM7RsBrXxyt0SwqliXZYXZD4ZWT5lZKyyVdlEVAVLxlY5b+M/s79yKY4P4dUIGv0lZ3uD
	NuV1NDYT1abge0YjIB2mICGN7Cvksigi+zUVcnuuyaANGBNSZvec9/4lApe0uoukYWGuRjUYFhZ
	v9gID1bnKpbFft58e52z+w1XpOJ7iG8U2lwan6DV8kmO/lIwDbTkE09LDJV6aV3hqzAIZiuJefs
	2FOIaIWcPinhL1pklyUWl0TJ1fe2ypnhcirzhm4A0d+8NEybbdLpRt2YY6Yq5P+Jr5DyiRjf0db
	yStA55Gx4hzGBwirb+BYNULzhy9GTLiLn63s1hZ9pCDpdTIDqUVXDPKJLJr1/KI=
X-Received: by 2002:adf:e010:0:20b0:4e3:326d:105f with SMTP id ffacd0b85a97d-4ec1e51c046mr6873254f8f.24.1797592886606;
        Fri, 18 Dec 2026 03:21:26 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5bf52882sm19054371f8f.32.2026.12.18.03.21.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:21:26 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Subject: [PATCH 0/5] KVM: arm64: vgic: Fix some minor vgic initialization
 bugs
Date: Fri, 18 Dec 2026 14:21:02 +0300
Message-Id: <20261218-vgic-setup-v1-0-b4fac7ab895f@pereq.eu>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/02MPQrDMAxGrxI0V2AZE0qvUjpYjpqogxusJBRC7
 l47XTq+7+ftYFJUDG7dDkU2NX3nCnTpIE0xj4I6VAbvfE+erriNmtBkWWcM5KjnwNEFgnqYizz
 1c8rujx/byi9JSzO0BUcT5BJzmlr052oNHMcX94TZjZAAAAA=
X-Change-ID: 20261218-vgic-setup-41016b4ba041
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Eric Auger <eric.auger@redhat.com>, 
 Andre Przywara <andre.przywara@arm.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>, 
 Sascha Bischoff <Sascha.Bischoff@arm.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 kvm@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.16.0

These are minor bugs that affect vgic initialization.  They come
from our formal analysis at Pereq.  I don't think any of them have any
effect on real life, but they're hopefully easy to review.

Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
Dan Carpenter (5):
      KVM: arm64: vgic-its: Reset ->vgic_its_base on error path
      KVM: arm64: vgic: Don't lower max_vcpus when kvm_vgic_create() fails
      KVM: arm64: vgic-v3: Reject REDIST_REGION after a legacy REDIST address
      KVM: arm64: selftests: Update the mixed REDIST_REGION and REDIST test
      KVM: arm64: vgic-v5: Read the VM id after the init check when saving ISTs

 arch/arm64/kvm/vgic/vgic-init.c               | 13 ++++++++-----
 arch/arm64/kvm/vgic/vgic-its.c                |  2 ++
 arch/arm64/kvm/vgic/vgic-mmio-v3.c            |  2 +-
 arch/arm64/kvm/vgic/vgic-v5.c                 |  4 +++-
 tools/testing/selftests/kvm/arm64/vgic_init.c |  6 ++++++
 5 files changed, 20 insertions(+), 7 deletions(-)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261218-vgic-setup-41016b4ba041

Best regards,
--  
Dan Carpenter <dan@pereq.eu>

