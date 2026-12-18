Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592897;
	b=bcVTaDNtHko7YYgHbSbCGql/Er3c61XBRpw5Pl5NyWnyWO5xrZVwkAyY6GpgvdSb/Mg9
	 999/6tbZnwP+qA+S7HSaNS78X8ofcPsB82ySgAZdNr4MRuzb/C+f0VpaVEWxD4Kl6jA2J
	 DExcPSUgezMjvVatfMPYXSuQU88pxCQdwK33hNbNuuDksP16booSs7/pSGOK0au/fv6VM
	 SWtKin/kVP31z48D3ctP7LYqYF4N8V324uiIdC8D1vmTerXLwdoVg66yT2YDO8oA6UGyS
	 HXJ67rCwMhLxSfYG6Pu/PuM7IVZfjYzlu4424TR64sE7fmwWX66fcXoeCzZcoq7mzPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=/trIjN5DnYyjpZsImjfDCW4fP2cuI8LESVFxOgHZE8Q=;
	b=kypB/D0kjOgdUdPLDtTnDv8C3GDBmLObBE8OjPCSo9HnSRQEHZgzKm5+BaioPMSh0ews
	 4Iy4vTFCVfMHXSxkjairPqIhrPtz+veP4jSioLGsvaZcAs6TAgr/S8MFxGN5ZUA5Z8Uvo
	 jjqhHKN8TSWUaifZQKiAIskV1nQu05MFAbxWQ0Vvg44OgClzKrSu2HKs1JuNG904EtI5G
	 tO50IB3/Ntm1rGNpg8fu4OgwnqtsKABPQ6YZVfx6EMWhC8KP1mOmreuO5B7l6OafFSzoZ
	 btfRtWJ9Blrbsjt2LBnyCji4sVhcJUJBN05x5dES1KdbJfnEjq/vvJ1JO6x2sQTFJIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=X5rfunas;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46F4E606A32D
	for <kvmarm@lists.linux.dev>; Fri, 18 Dec 2026 11:21:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46F4E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=X5rfunas
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso17475115e9.3
        for <kvmarm@lists.linux.dev>; Fri, 18 Dec 2026 03:21:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797592896; x=1798197696; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/trIjN5DnYyjpZsImjfDCW4fP2cuI8LESVFxOgHZE8Q=;
        b=X5rfunasa33M/zCEfxz5RLlS61ddzVOFua18tdaYXugqBENuC9WwcwwIp8hMBAWj31
         AsFYaptb/GSFaSi+KyvxQs2m4gULSTKg4vPVGm9VII9DzJo36u5g1Wzkzk0fdWPdpk56
         6t+XHWKu9EddquhPQOepbtfGBMIRowoeNgl14VBtZt9GNuaRJXVdfZ4tr25BYlfuQsSW
         viKpOfnZLfw840fy95gpSl96wC/31TpE2JFX36vSYGGzFbqrv9OrwudiL1dY8cVTFFIw
         EE6V9Gb3WR0KDjNUfR4w2hTtRIdjaKQqhVYUKeW84JA6rySO44Sxx2WXBHFQnlpdXzJy
         30dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592896; x=1798197696;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/trIjN5DnYyjpZsImjfDCW4fP2cuI8LESVFxOgHZE8Q=;
        b=VEQYNVhZxhK2fiiy3K4ZNvauTSk5n9tuyvVa08ICFlAR3NBJwNVSJT5/ZX1w30QwiO
         bqRijDESWAj4Cvp/7pi8t22+qjYqWqo3K42KRS0gdFhUvMZmy05lcByPnI5dTNgogkEc
         FfP8OsjzVv8WLXpH8bqd9JNdsut8N/sR6PIv4MQ6juSUGc7jc6iJg0G3WKWwN7mk0MJw
         jllCzmzqevWcJr+HzErmesBJXhOO3/kfpEQgPfh5qFO/mu4U71NYI3rWP/jUxQBTmj5Z
         PlKj+XPeLVkdqOx6BWtQfD/AXlobLRhlxG9pY+m19uyMG6vDTVnLnLXWhN52HK8tMNUL
         tJNg==
X-Forwarded-Encrypted: i=1; AL+hErHAGFaZSTJElEuR0glPg7BCd4j5LD5oi8VUYw2x3U68+xSVpuIwCbg4w/U2XC5YpSSN9oDTkk8=@lists.linux.dev
X-Gm-Message-State: AB4q+uGTtSShMfLO5r3O4qQy6rVCyTBPl80dQeHhsXeCSy/N41I4xb5y
	AELBe5PsSTfD7zb55yamBLzo4AHb+nzExUfPQb++hei+pcPO8a4lH4si2tqHcOaUwEY=
X-Gm-Gg: AZFdTZdoYUs06/C4vAS4hf+8NJRy8qwITwgjyPTUpUSDsj+EWeXIqRE/lg2iB5/pV4S
	+nQQ1nYjNdzUB3iuGt+jbgi31XcNMEGuMiee5lF/icYGXMx8KkZMES3uJtOEZua4D4m8JmkzA4v
	4rNwNhmcz5vxAXj38YXbqLqv8KBluezHuA5+iuf+BRyXz8IqOIJBvkH5zYPDvHkrSUdSq1FJG3u
	SXrO75STT2O1epyz1ylGdIKKumNGR6rdlusKXxgErbJbGfOMr/VDjLzQ3YUwvTq3chDW/2KculC
	R8m+a/hXNARfYCb9ZdxxmUGVO4SuRG8kUthgz7/CHkIn0By5WYWHLVNm+msmPwbO3nAE4D+xMCd
	2ZAZBcrW8dapPNznRwSq7SAhmn8RAnxoO37jlChCQfK1hkQxGkEWv+a2iVIgBsTgOCMFQGj5bXB
	MHmEu3DTjjLUeWunyCa4Z2jcL/HGdyn6zqs5xAdprLgYZiNghdeBE6yS1Ym8mz0AUMYRyKARz3O
	Vd+5qam/Ox9Iz+v5+/pIozBN12V2lTe8mS2TE9S9PnFc/6TplSD7817Jzu3PWEUP0zVmIwLptCl
	c5f5dWbCIzHSaLcb8UFy8oN6fkJR6+LxEpkBArqIGA==
X-Received: by 2002:a05:600c:8b27:b0:4bd:957a:b3cc with SMTP id 5b1f17b1804b1-4bda5f6955amr29491115e9.30.1797592895728;
        Fri, 18 Dec 2026 03:21:35 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7ec72sm356115615e9.2.2026.12.18.03.21.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:21:35 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 18 Dec 2026 14:21:05 +0300
Subject: [PATCH 3/5] KVM: arm64: vgic-v3: Reject REDIST_REGION after a
 legacy REDIST address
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
Message-Id: <20261218-vgic-setup-v1-3-b4fac7ab895f@pereq.eu>
References: <20261218-vgic-setup-v1-0-b4fac7ab895f@pereq.eu>
In-Reply-To: <20261218-vgic-setup-v1-0-b4fac7ab895f@pereq.eu>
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

A VMM places the GICv3 redistributors in one of two ways:

Old: KVM_VGIC_V3_ADDR_TYPE_REDIST
New: KVM_VGIC_V3_ADDR_TYPE_REDIST_REGION

They are described in Documentation/virt/kvm/devices/arm-vgic-v3.rst.
It is not allowed to use both ways and vgic_v3_alloc_redist_region() has
a check to enforce this but it is not strict enough.

	/* Don't mix single region and discrete redist regions */
	if (!count && rdreg->count)
		return -EINVAL;

For the old style REDIST, count is zero, and for the new style
REDIST_REGION, count is non-zero.  The rdreg is the region the VMM
registered before this one.  The check rejects a REDIST registered
after a REDIST_REGION.  (Really, only one REDIST is allowed and the
next if statement rejects a REDIST registered after anything).  But
what the check leaves out is that a VMM could register a REDIST first
and then REDIST_REGIONs after that.

Add another clause to the if statement to reject REDIST_REGIONs
registered after a REDIST.  "(count && !rdreg->count)".

No VMMs actually do this so this doesn't have any effect on real life.
It's just a correctness issue.

Fixes: d9b201e99c61 ("KVM: arm64: vgic-v3: Fix some error codes when setting RDIST base")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 arch/arm64/kvm/vgic/vgic-mmio-v3.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/vgic/vgic-mmio-v3.c b/arch/arm64/kvm/vgic/vgic-mmio-v3.c
index 02292f8e0b43..2c65aeeca516 100644
--- a/arch/arm64/kvm/vgic/vgic-mmio-v3.c
+++ b/arch/arm64/kvm/vgic/vgic-mmio-v3.c
@@ -934,7 +934,7 @@ static int vgic_v3_alloc_redist_region(struct kvm *kvm, uint32_t index,
 					struct vgic_redist_region, list);
 
 		/* Don't mix single region and discrete redist regions */
-		if (!count && rdreg->count)
+		if ((!count && rdreg->count) || (count && !rdreg->count))
 			return -EINVAL;
 
 		if (!count)

-- 
2.53.0

