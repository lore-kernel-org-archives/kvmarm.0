Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054266;
	b=dAjGk8imnUGGPkXP72y1puYvPrxL0kQ50FD3+7AVj7NE9xNaQlA3t0yPLa9Wcsevvpze
	 7azecwvfVH3n0+CbqL7WVsTxwx8KYzT7R2utYb32nVgjnJ7tpKzaSvYH5DOv+8jJxUoXe
	 D28hXi5JoNKYjdfRf9BfmFuemmKBqjXe3osZfNaqsQ89A7y9xUjJhTsoY+YJm1UH7ySi8
	 WqQo68CGdrFPWlLKlWFgpwNI7V6nMxdVAHLXqBBni/hQYilWDt+DhasrhBucTHOqGQ1p2
	 PG+0rHJw7JLPr9VH7dobv4P6mE5zii6ypsnDdOQ2hA5kn8QpiFYVeEVzIh0YkCfr+Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=f1ahLnB4p+K+8m2OqQeTPbZAhaMDXD0/fW6IjF37JoI=;
	b=g3U2G1FG4Oxi6dIXMQvQSU70kX/K9bPruWrsbNJBFVv4LBhV2TRHAeslgdXzjs4WOCn3
	 5EzZVj56YuYluB7wgHx0LTOlyhbl0LFXS0rZ3mMJoOG/2q0XrkyZkdcjUGU+0D3E8kk8v
	 /98tcPAM5Uh+5x3MdS9BiABAh9rEYYx1T+l3dspCLWd+XaUolgoB23B92IaxH5t/rZXDL
	 tDvHPczU2lUL1crEGH9GdzbW2oBNtqaXZKq4yLXrW67rvOW5cK5YrG2ZEgIBQo1GLuDME
	 fHAiPfoh33SdRaMOKBHkAG2mC0B296QfJSg9YrLKlgfJci3wpQ/li9uWFXO/H37kjtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dxpLfuUo;
	arc=none smtp.remote-ip=209.85.221.70
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com [209.85.221.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 466C3606A31C
	for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 15:57:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 466C3606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dxpLfuUo
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-49d70f45b22so6786659f8f.2
        for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 07:57:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796054265; x=1796659065; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f1ahLnB4p+K+8m2OqQeTPbZAhaMDXD0/fW6IjF37JoI=;
        b=dxpLfuUokmG0wkZpHZ54lV3Ui4/lYRAAhGXud4+XF1PF25h9X90J1MCUB9zRzUdbho
         9OGmzyMoh58xVLazP33OcBiklNf9H0mM1f9XH/Q114gPyXi/yS+OnsCMP3qweQc6bJ2N
         oNhPaOFhK+yy3ogEsf+VNe6CslxzLWSm+5czWq7s/fI0Jso7OjnTxOrZXz5MlO0gD8wl
         yOsxHOl4GH4drt0ZG1SSl0gIWOPX3fMOjK4+7c+jBIYoh1Kxy0BuO6O/CcvB74JmyqSE
         xbKVwQk5OdQx3JEOwgbKDjYkNj1Twu4D6k/YS+hb+gQoDLPOms2g2dMXAjVT4HBqzvI8
         v66A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054265; x=1796659065;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f1ahLnB4p+K+8m2OqQeTPbZAhaMDXD0/fW6IjF37JoI=;
        b=QaQ1B3boeEcWtSHWQ11O/IaNMZxqBrek0fKE9hU5npSXVhNiMcq8OMeNFrbDkR5Uuk
         gdv3CQ+LKnGQra/3UrGTpNUKrrIA0uEoPPnmiQTmrmAVTO/1hmEbyGImecFPRxn7DcHN
         Rm6dpkzv6y+UQu61sGsMGe3irgykVqa+BxEo6cuOmT88ojFJ0/8/R7P/MCfZ89LJ07Pm
         rwQHbPlgoEv7ZRWOO8O8Lyy/6hZR7VtZcwy5ilK9qT4Z57WCz9fyvqwl+LU8tAl3Pw9o
         xhA3H6VKVf4wJDczL6mb+EOt6XeyDlJ2hUic+zS79m0PlEdpu13x820YrWYNsmYzze8p
         gWFQ==
X-Forwarded-Encrypted: i=1; AL+hErG3N+ZdRVCOBUjI2hc7LnKoTuckLw256mhaXAlnhcGx4XnEa+GVFXmx3VifW8F1aLqLFCiw6N8=@lists.linux.dev
X-Gm-Message-State: APuU4Z+ZMbsj1aYq82QE/IM+NUvinQLneKzYIyqLAcVpdL8NnTIhBL5g
	fCVC3EdOrywotJBjPwEEzaYBxhrugewGW03OvmXrl7XhyVowhVyxTzntWKcZdZK8LL18LkNhFj5
	JxJoRL+E9e7/aW97VNNZTFA==
X-Received: from wrbgl6-n1.prod.google.com ([2002:a05:6000:2986:10b0:4c1:bba9:58d1])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6000:402b:b0:4a4:f86e:d97 with SMTP id ffacd0b85a97d-4abaa976a91mr63459067f8f.1.1796054264371;
 Mon, 30 Nov 2026 07:57:44 -0800 (PST)
Date: Mon, 30 Nov 2026 15:57:00 +0000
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
Message-ID: <20261130155710.2371874-17-vdonnefort@google.com>
Subject: [PATCH v5 16/25] KVM: arm64: Warn on pKVM guest stage-2 block collapse
From: Vincent Donnefort <vdonnefort@google.com>
To: maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Cc: joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, 
	yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, 
	kernel-team@android.com, fuad.tabba@linux.dev, qperret@google.com, 
	weilin.chang@arm.com, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

When pKVM is enabled, the host relies on a pkvm_mapping tree that
mirrors the actual hypervisor-owned stage-2. The hypervisor is not
allowed to silently split blocks or collapse page-tables. This should be
treated as a bug.

Therefore, WARN on guest stage-2 page-table collapse which would
otherwise be fatal anyway.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 arch/arm64/kvm/hyp/nvhe/mem_protect.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/kvm/hyp/nvhe/mem_protect.c b/arch/arm64/kvm/hyp/nvhe/mem_protect.c
index a22d3cef7df0..90651bc5efe5 100644
--- a/arch/arm64/kvm/hyp/nvhe/mem_protect.c
+++ b/arch/arm64/kvm/hyp/nvhe/mem_protect.c
@@ -226,6 +226,12 @@ static void guest_s2_put_page(void *addr)
 	hyp_put_page(&current_vm->pool, addr);
 }
 
+static void guest_s2_free_unlinked_table(void *addr, s8 level)
+{
+	/* We should never collapse guest stage-2 tables into blocks */
+	WARN_ON(1);
+}
+
 static void __apply_guest_page(void *va, size_t size,
 			       void (*func)(void *addr, size_t size))
 {
@@ -294,6 +300,7 @@ int kvm_guest_prepare_stage2(struct pkvm_hyp_vm *vm, void *pgd)
 		.put_page		= guest_s2_put_page,
 		.dcache_clean_inval_poc	= clean_dcache_guest_page,
 		.icache_inval_pou	= invalidate_icache_guest_page,
+		.free_unlinked_table	= guest_s2_free_unlinked_table,
 	};
 
 	guest_lock_component(vm);
-- 
2.56.1.839.g22a8290db9-goog

