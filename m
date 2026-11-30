Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054264;
	b=YaBLdVONXhLCL7UwfTvkPXhCaK7qmFmlfP0kVDRSM/koA88w642dJrqdAsARMGqeXAKZ
	 X0L/5WdtIc/rA/Bj7HoxL7P8bKD5Hfq6LPE6Pswj0BLzNtttMQ92P37IjksUYjRsODtKK
	 De1kqe54s7NxsciPDJCAsTwxTtNrz22TAkN8QlMs2XF6qhfOIiVJB2PZ3kIwdrvmzCdIz
	 Iyyo8qJvhW7XYhwhaGZcb0Bc1h2RgRlU9fCfjZmc0UJ1EPH5A1UmJDqyv3za3OA+WPhwC
	 2hswZJfOe5ZkxvEE4/VKjmb0QWbnnFncK8elGZiTliLf7A9W3xp60LNJGKi9XgKdiXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=7nDXvz1tpkUjzBWnUUCHZqF1C5EegPlmO2VmH6m8r8U=;
	b=K+o5XcgUwlItu751MevndJCrVtl87OBvArMSmkBCfMGi97OX15HSkXLNA2gJCz+PAhbl
	 C6K6j6Err61qyRyG9Qg0CzjCSOHOhxiHkIJUT+0HO/T+XiapFW7kefFYmCPMppfJ+s/RN
	 WPNrVhQeSvIy9cUtFVui85e/jrJ3lJEiatENmGZlOTpuhdYPY2sZIhYIL6ULZ8TQ+sZeo
	 uSOLYPO1oOQjlYizN1diFhQNRPtep94rvfL8/UKkt/KNs3CueXMLjAb44ZqvGzFmkYysc
	 x2dG8cZ9rbe7vD9nFZI4IJT2vhS882vOCVLnDQ2KFyXWwFkXKyEasYD8+5KLJ35Zdcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TdqOQAIW;
	arc=none smtp.remote-ip=209.85.218.71
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com [209.85.218.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBF04606A31C
	for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 15:57:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBF04606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TdqOQAIW
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c5095dd1514so916709966b.0
        for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 07:57:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796054262; x=1796659062; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7nDXvz1tpkUjzBWnUUCHZqF1C5EegPlmO2VmH6m8r8U=;
        b=TdqOQAIWNrNnaJxwQ2QQjQ3h6QE/EEzocoHDaRD1tL8RX/Tc6NbFPTkhzIaTwXNw3x
         GDrU/CFDrEReMZj5F9iJdccC1AZjWqqUB5rgGu7SvdN0q/+7paCTL0r0bDX98doenuyo
         loGjthkSjB+d0mXfDfVaj4JyMEE0LIX04myjRwU8m4DG1/7iVrWm6UxvvCsYSEBwyj1W
         txDhSunhxXCfYAV+l8rB0zyFZhBzv1Rl0SaoVR+OkuC/q9Y5l+RxShHPRG6K5Zs8MLPy
         pAsCACyLsuKOnTAnJM8fP85xqwnNYjxoAWi+DPAtjVw9XKO6iA2D7G+WwXsYRJ8ySejC
         za1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054262; x=1796659062;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7nDXvz1tpkUjzBWnUUCHZqF1C5EegPlmO2VmH6m8r8U=;
        b=sq1dk5l875q8AQ74f5f5jAqXe9hLZczWQQjf/mY/+Ao4FnJdWE1/XTirgXRsZ3BCOz
         icopche3tAUXMnLARF6y+owYR5mT0rCc/xHhlcP95PbpJ72A8z+7iHud9x6ITk6vzcEq
         mqrkOAwMNDr7GcUa68CDGhQdO8U7d0jP3geHu6RW75XhMD4+d5Tx9Yk2zDDYfEdgG7IQ
         l/Xpgp9j3qPHCIsN7oSFCMfTPhR4L3G4D8vdO8hvu7Mqi65cDIghIoCtijqiExxtQMfO
         hZ4JBSq1I0/rlMXpcnD9EePnjLMysXYmWyff0nKspqrjKTX0WuSV/jc9ECaHpVEw5QBS
         BY5A==
X-Forwarded-Encrypted: i=1; AL+hErEKlG8k6+dvIBVURSZJm4+dzbG0ABWmlwrf2QUACtYXVsPacTsDJqA30O+zHFpa72xut/yGwqE=@lists.linux.dev
X-Gm-Message-State: APuU4Z+9dxyeWkWZjBCQNUKILRMvQCa8m7xx6vosrCXbdEy9MrbkE81w
	MRi0haKc93TfQi4bfHwf65TMIjevn9LP3MV9F1GyyvrX5Et/w6KF5BPFiC2ZFwRKhxfssmgVTSh
	2psahcqqJnEPFxqvgRqj4aQ==
X-Received: from ejrq26.prod.google.com ([2002:a17:906:6b1a:b0:c50:48bb:e066])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:907:9692:b0:c48:ddac:7eb1 with SMTP id a640c23a62f3a-c513aad95cbmr2752765366b.45.1796054261977;
 Mon, 30 Nov 2026 07:57:41 -0800 (PST)
Date: Mon, 30 Nov 2026 15:56:58 +0000
In-Reply-To: <20261130155710.2371874-1-vdonnefort@google.com>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261130155710.2371874-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130155710.2371874-15-vdonnefort@google.com>
Subject: [PATCH v5 14/25] KVM: arm64: Handle huge mappings in __pkvm_vcpu_in_poison_fault()
From: Vincent Donnefort <vdonnefort@google.com>
To: maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Cc: joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, 
	yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, 
	kernel-team@android.com, fuad.tabba@linux.dev, qperret@google.com, 
	weilin.chang@arm.com, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

In preparation for supporting stage-2 huge mappings for protected VMs,
allow __pkvm_vcpu_in_poison_fault() to work with PMD_SIZE mappings.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 arch/arm64/kvm/hyp/nvhe/mem_protect.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/hyp/nvhe/mem_protect.c b/arch/arm64/kvm/hyp/nvhe/mem_protect.c
index da5aa3bbca72..f68384dc822a 100644
--- a/arch/arm64/kvm/hyp/nvhe/mem_protect.c
+++ b/arch/arm64/kvm/hyp/nvhe/mem_protect.c
@@ -994,7 +994,7 @@ int __pkvm_vcpu_in_poison_fault(struct pkvm_hyp_vcpu *hyp_vcpu)
 	if (ret)
 		goto unlock;
 
-	if (level != KVM_PGTABLE_LAST_LEVEL) {
+	if (level < KVM_PGTABLE_LAST_LEVEL - 1) {
 		ret = -EINVAL;
 		goto unlock;
 	}
-- 
2.56.1.839.g22a8290db9-goog

