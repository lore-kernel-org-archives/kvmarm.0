Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415330;
	b=epuxkEjPuzYXFrt4pZhKoz/iDktJ7oFe6tCuUufNk7nCUov4DQtZdO6UZjk2Vg7yDBFY
	 eOtT5VIZYbw7kuM9b3WUyfSOBoCxR059tYnVu/o8OyGf4GdWaHsKntpnn2LJutyYS1hdW
	 qxafBgeu0WX7A5ZESuVBUPrJ93XNuinrIqr+iprtB5JuOmvjBX7TKm8hO/Y76rE2IwnDv
	 YJO6G1NOIPvyDUc9DsutTP1J1PmGmaTv+S733yTsVjPfsOZBYAV75gWEVKt1Q5nxeLco7
	 7ijA4exPTyXjzETTFzj9qeCmBG7qCV/ncf3H+gVeHbLpXsTyNSpea79WRU+ZvlLP7nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=4tXHNRDzTOnUJ5Btog5eI9ubRKLOEqYTSVYqIwQJmWo=;
	b=4cWNd69ro0dhyGD5Vu7XvWpKqlU2moxgfYf9hTDd8+STz0L7kQpYaB+Qlqp7wSoc/32L
	 Kw9j7Dav25oZaO5mjEpPnKhnRPXNQw3P0KyoaaeVtKg7M9ixaoxbh3XfvVkMyIIHGqH4M
	 sE+Peol9qoei0DFLeVoWcDIqEBsToqXd+H96L3MAr36fdAwkG68m06YFZCyWQvCyTmAx4
	 wgeO36rf1qPD3aOd7pYk6WVobOudUWic2DjZAQElZOxy5kWyCYayruB+TiK9LXK32xIoD
	 lamEfrZ/VxoI6bcw8DSspYf7NCUI1vWPaSfqlMarXy11JM3F5pTiQJ7e0iE88CGLdPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=ZKAQx7A7;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C311D606A322
	for <kvmarm@lists.linux.dev>; Wed, 16 Dec 2026 10:02:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C311D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=ZKAQx7A7
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so2165380a12.0
        for <kvmarm@lists.linux.dev>; Wed, 16 Dec 2026 02:02:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797415328; x=1798020128; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4tXHNRDzTOnUJ5Btog5eI9ubRKLOEqYTSVYqIwQJmWo=;
        b=ZKAQx7A7b93YnCxYkPbHO/+VKL6pRh1i3r+ZDyKJkRevxzFUcSZcG9Z1EoHIUbvKf0
         E37U0zYNIAoPZ1qxvuRBw2xCrhTYhM5INH5JaWBOC7c6Z1nimrzCLrvh86Y4qmFwKsTz
         1OXSOCViB7n+dpTildbp4usCSO1t9HYLkmeUBQiWZJttVN9Hf+y0e39j3bpH6VeOql2h
         w+VBbM+65kyEmiGKt90O0E7IBITGYruq++teoZIzfyha9OXYobJ81Ipox9ZHc9tRFXux
         vbAwDJ4Q5Og08tAmjbvC+HsAsGQwfK3jkKm6BeCiJ2aPs0b1RBrtYX4jCtRL212Xgmka
         JDnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415328; x=1798020128;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4tXHNRDzTOnUJ5Btog5eI9ubRKLOEqYTSVYqIwQJmWo=;
        b=nnHyBBYrieYO0qMek3xGAIwg3C9oYUDYVMvRkP2VrOqqLFOa0YGRx+OTpCoBbjIgQM
         +26D9lMueQn7H+YTC1f1gwT1atiqtCWdoaJnZ+mxMtXP0gIPtemUbAWBnq70781BrSss
         VyR4/TWcoTR1nhh/Ag0u94jXO43angN3ZaESWbN4Ur5V4J/cVgV0ogikYa3EiOXeZSvU
         VIKSTbLWa8Cs3QeTLeL4azZzZ+CIz/8cLW8Ozf4X17/6DKDNZvrsHtp3mtwRY2ACGeyj
         JpYc4e3VZaOYAlpl/AEJQm4KNR9YiVRWaWxN253DX5wq3xUukCenz2pIqgqDWYaWUUyA
         7uaw==
X-Forwarded-Encrypted: i=1; AL+hErGc3VB78AtZaj1o31yJpoEAmbIwlmZqzdn36QNAS6xCW5zkAAI+qzGvHigaBqgjc/6GaUEVD78=@lists.linux.dev
X-Gm-Message-State: AB4q+uGoxCr1XO1fFW6Roj90yxKH6rT6n5E2Vdvl9O4wtnnSYl5SPktf
	+QqyPv1FupAeNRpyA1XTxflXx53+BmO5xux2VCbbpJyT85ViTYDJzVcsVtFfHmmDXRM=
X-Gm-Gg: AZFdTZdj7+nYhHoBj3xZAT46JD0HOwGmfvu3al+yLP9aMq9EOjw8dlswLqxuzJ5Nk3W
	ip7wFWAPfNrlXWduA+V7OUyvpES4rFvMOZ0AzlGwtZ66QYEGY0MuCxzjPuZ4TMJ0aQsq7Zr6Dxh
	Igj7U7OoERBat3IFu7xn6Aq/TTLLoffx+U96eX8vrAvmN2ZME3BRv+ifb2PDmUaZcd182mWEC1k
	Jhmvvm66omVAjfnpqU1AwmCqnkUhJIcCPlQCQU8RYmCX8edBMsaMV4O7yEFOWNa5Ch07QyWLElT
	tZa+wxzi90803FrBSlP2XpD8ZRnP56GU2Y+Smgm+mS9xMF8/PRcAKWGwvwNA+tFGxCrcKW8hBHN
	wpUIM1G66wLfF0OFyVpfLCuSr5uynf/hlNqWftQ+Mf9Uh4KHlVycl5KZazlvhhG+2MWB+ZCzm5s
	JBRwcEJl9LDAwPXBFgGdh0rYusRWNll0Lk1/2S5UTVUIDNL26fo7PPE252JEwC3Ra+m3ZVd4mfl
	WAeZtrd6jAoa+aspssCU7+XWLoZE6t8X3vVn2osljkPP5BYwRqpgQSiPIQqDGpahLdtYuXrTK0S
	taNeekH+zsxzNRG31b0poieM5xyu8x3DPSQGbw6rbPY=
X-Received: by 2002:a17:907:d16:b0:c52:5e86:a973 with SMTP id a640c23a62f3a-c5675031fb8mr134823766b.16.1797415327260;
        Wed, 16 Dec 2026 02:02:07 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41d11dsm5347895f8f.44.2026.12.16.02.02.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:02:06 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Wed, 16 Dec 2026 13:01:28 +0300
Subject: [PATCH v2 2/4] KVM: arm64: vgic-v2: Check VGIC model in
 __vgic_v2_perform_cpuif_access()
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
Message-Id: <20261216-vgic-v2-proxy-v2-2-2f9b7b54a699@pereq.eu>
References: <20261216-vgic-v2-proxy-v2-0-2f9b7b54a699@pereq.eu>
In-Reply-To: <20261216-vgic-v2-proxy-v2-0-2f9b7b54a699@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 Dan Carpenter <dan@pereq.eu>, stable@vger.kernel.org
X-Mailer: b4 0.16.0

The v3 version of this function, __vgic_v3_perform_cpuif_access(), tests
the vgic_model so this v2 function should test it as well.  After my
previous commit this test should never fail, however, it doesn't hurt to
check.

Fixes: bf8feb39642b ("arm64: KVM: vgic-v2: Add GICV access from HYP")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v2: The patch is the same, but now the bug is fixed in patch 1 so the
    commit message is much shorter.  This patch doesn't fix a run time
    bug any more, it's just hardening.
---
 arch/arm64/kvm/hyp/vgic-v2-cpuif-proxy.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/kvm/hyp/vgic-v2-cpuif-proxy.c b/arch/arm64/kvm/hyp/vgic-v2-cpuif-proxy.c
index f0605836821e..fe931c6b8817 100644
--- a/arch/arm64/kvm/hyp/vgic-v2-cpuif-proxy.c
+++ b/arch/arm64/kvm/hyp/vgic-v2-cpuif-proxy.c
@@ -42,6 +42,9 @@ int __vgic_v2_perform_cpuif_access(struct kvm_vcpu *vcpu)
 	void __iomem *addr;
 	int rd;
 
+	if (vgic->vgic_model != KVM_DEV_TYPE_ARM_VGIC_V2)
+		return 0;
+
 	/* Build the full address */
 	fault_ipa  = kvm_vcpu_get_fault_ipa(vcpu);
 	fault_ipa |= FAR_TO_FIPA_OFFSET(kvm_vcpu_get_hfar(vcpu));

-- 
2.53.0

