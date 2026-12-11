Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013402;
	b=xLPkYxgyNt7nIsFjiXgHxubp3LL7Jpy7SelokSIUu+BhrLVKQbIZzqSSI2OI1IPvH8WU
	 Uie+gZaQVfgtpPFUsjsTde2yvpbMMWDy+buWmmoL2biqu5IfzVketOjflLxQkQi0mEUzV
	 Yah0fxJJ1779f1BqkxsMvGVc5GhfbbNxdJri3TyIqNLbR6EktTDNLcNSt5k2hO446PbG5
	 zXkO3gI0bcgG1HbFbhdABHdWnUk29JQw00XvD2w45vWcMSJVguvt/vhfD5oUG1ytBArz9
	 +uWuCRHCnvDWe2hC11z5rRdgfONnNhIWx4CAzg3IH/42RLLQWnUBUvAJXRFXXevPuUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=AGJPXwLJkTl6R73dhr4zlsyaefoqX3TVI1RKbzljMac=;
	b=uKzjmCI0oXODZ6RRwjx0BmgECKJnAuJwF8llfLn9GZsS45ojnVfVgCqHF4I7115I84zg
	 sYUy2mB+znj7W6d0+8q9P7HCaEcL/uWaoXjK78z6yOusNipS5E5KRpmwb0UBA8QYc3q1R
	 8AvBmBKunmgOQTbXDMAfcH4U4uU/yPsTGgim5zrD27wHZ5Uxlk0g+iFb68wJNMSYVKkMO
	 pL1ya2LxjCtuMwvE0DNk7i0PJle1X9+us1EW0GK6cqumeSyQ6n45S8bV2kZeSkAK0qIC0
	 42joXRwq+BPeiqH7k+zx1MDHFBwv9Loc+MtqdG1WsS5AiCS62zLBWLdThXOEuLmbtRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=A2SkRAcX;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2AB4606A684
	for <kvmarm@lists.linux.dev>; Fri, 11 Dec 2026 18:23:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2AB4606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=A2SkRAcX
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-57f046962e9so973416b6e.1
        for <kvmarm@lists.linux.dev>; Fri, 11 Dec 2026 10:23:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013401; x=1797618201; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AGJPXwLJkTl6R73dhr4zlsyaefoqX3TVI1RKbzljMac=;
        b=A2SkRAcXjfox24T7CIon5Yu+A8cZaIbgrsv9hdE+KkOcAnfS6KCAe5Orm86O08Qaiw
         B9KBpEoyFDt6vTi+QKMxPAiWJiMPHlQrqzUORhYBWzAIRMVGtDvfhZMYl3MFM0hbY2YR
         jqFNARIppw1YRGV9KtzRs4lY1NiiQ74dYwHR66DdeHi2wtikIimgkdBsnCv4tabDEwo8
         UJJuPK8NiAdeq/P2d2B1hPSMY7I6Bh4oYvnmE8qRWudyq9IHXLALMonboCxodCgplnG3
         pk5ISiOtiIvBiySZGs90TEakXvXCG1OMFfyQHf1JTRhQUe43Dog68CK0Reqw1RfmYE9H
         mHIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013401; x=1797618201;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AGJPXwLJkTl6R73dhr4zlsyaefoqX3TVI1RKbzljMac=;
        b=JmMUL1wTQQsD1XI0OsdtPJUYNU/JZkNXEmOdbh3dlWZD/ZpOYFgsN2Tino1mMsW3gF
         RL7mf0j0JQZyL6lJ9/FuXPEnAS98PbCBRq/kgIFizDPYSb/WQGKkRU7KMIxyFa5dCwOl
         l2NdZD8vPC1C87t4wUOa4tAKj79XFoiaR2F98hmqlLB6gMcPBlgI6wxfQ2gminkp2g2t
         9/y/6udJSbuJtLlCKEAmxopEjLqU0C8dVQIgPMbM5/6NeExCKwwYhZEMj1u83qrn9uxu
         eQeHOGxLcxe6N/X5pkIzGro6KpYgSO8OfXvyIZ6yI9H1d8UW6Waonww7rhL1JnnSMFa7
         88+g==
X-Forwarded-Encrypted: i=1; AL+hErERCrWf8s/juRDJT/xLI7oH2GbzYHIe12zP4OTlT1UOMQd0sPQEAYBfZBWLuJ4VryivgsdK4kg=@lists.linux.dev
X-Gm-Message-State: APuU4Z+gMFU3CVcYH6KrEO+Cf5SU81vZjem+FTLdgmsRFkSeBq9iDMlq
	tyJmzUS2tkA0YGpHD9Hl96Zbqt5IPJITtUt7GvVCjW7FnwFaAKWUYp6riCULFwrazKTVmpin04c
	+920EyiHCXwvz4gXFtW+dKYe4/A==
X-Received: from jagd12-n1.prod.google.com ([2002:a05:6639:c:10b0:61a:c6d0:40f4])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:3092:b0:4f5:eaac:5151 with SMTP id 5614622812f47-57fc6337315mr4099980b6e.39.1797013400672;
 Fri, 11 Dec 2026 10:23:20 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:37 +0000
In-Reply-To: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211182238.2460233-31-coltonlewis@google.com>
Subject: [PATCH v11 30/31] KVM: selftests: Add find_bit to KVM library
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, Jonathan Corbet <corbet@lwn.net>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, James Clark <james.clark@linaro.org>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Colton Lewis <coltonlewis@google.com>
Content-Type: text/plain; charset="UTF-8"

Add lib/find_bit.c to the KVM selftests build using the same wrapper
pattern as lib/rbtree.c so selftests that depend on find_bit helpers
link cleanly when built standalone.

Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 tools/testing/selftests/kvm/Makefile.kvm   | 1 +
 tools/testing/selftests/kvm/lib/find_bit.c | 2 ++
 2 files changed, 3 insertions(+)
 create mode 100644 tools/testing/selftests/kvm/lib/find_bit.c

diff --git a/tools/testing/selftests/kvm/Makefile.kvm b/tools/testing/selftests/kvm/Makefile.kvm
index 283c59d7649c6..c1b6632c13061 100644
--- a/tools/testing/selftests/kvm/Makefile.kvm
+++ b/tools/testing/selftests/kvm/Makefile.kvm
@@ -5,6 +5,7 @@ all:
 
 LIBKVM += lib/assert.c
 LIBKVM += lib/elf.c
+LIBKVM += lib/find_bit.c
 LIBKVM += lib/guest_modes.c
 LIBKVM += lib/kvm_util.c
 LIBKVM += lib/lru_gen_util.c
diff --git a/tools/testing/selftests/kvm/lib/find_bit.c b/tools/testing/selftests/kvm/lib/find_bit.c
new file mode 100644
index 0000000000000..5534248c663f7
--- /dev/null
+++ b/tools/testing/selftests/kvm/lib/find_bit.c
@@ -0,0 +1,2 @@
+// SPDX-License-Identifier: GPL-2.0
+#include "../../../../lib/find_bit.c"
-- 
2.56.1.987.g2ec0ab4260-goog

