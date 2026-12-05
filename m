Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796467152;
	b=aJHO3aMIJiGuHKAMkNs+TjQ+TGa5cmXfJRqp/1lpqFYjSDKtBZn6NmZLFT0hDKiar4Xq
	 MZ5K5bFmFcB7WAlw9HeZoSFLVeRMiCBY8tkm4mNY0L5XiKvNDZgImqaxhyGu3regapB1n
	 2lIe4a5JuusSZkRrKW43zXX4lcm+/VfbgwIqkFIY/aT9Krnh8ru8zJSbrtydgYKQvPwtj
	 BgM4pcSEver4bgi+ESgg3u3S56e7/8iqyuwO1j48j/bT5TeMGBPwXFmXwETuEe12lQ816
	 BziJ7wf1LI8Rrfmr87afb6dFqduj36Kqmx0u9ABH69tcTOjNyGdBJPAFXGQu07MiUjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796467152;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4Lp7ZW8J64ICiVpLClumxoxf3Zg+dHdAwNNecQocHO8=;
	b=anKdl8nzBMMCm11zbws/ezI7jNb2O5ciN1HFB8kNZ7TX7MsQqfjwIJ5uYhacQv8hMNhC
	 s59vhKQYIL1gBtkzSDa/XU+PUAv8BVb9ko29nQq6/SELkP5D22sVZ8SdZRJAN8mkWEEMg
	 B4U0SwTeMK02M7r4kp+O8N+Xw0IXxypkujzru3BTLjmUkvBhtJcEW7/r2e0Rm3BfXfa/l
	 /ib9po28FGjDQuhuZoqAvgiG97zHoE54OnRrGVoKT5McmwQzYHoZJh1a02OqToT/e1bgK
	 Muz5vSvk5E810sAxoqcCvFLoOXGI+hq8Xd7HHhkcLKeUvJ28L0DWGMA2ZJblp3/2LYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=o4ljZ2my;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CBBB1606A32F
	for <kvmarm@lists.linux.dev>; Sat,  5 Dec 2026 10:39:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBBB1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=o4ljZ2my
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 67A271655;
	Sat,  5 Dec 2026 02:39:08 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.196.233])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 382B33F632;
	Sat,  5 Dec 2026 02:39:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796467151; bh=gJQ8p+i2KKlxw/ot5zevr33Usf3bB+aHRTMWC5igFNY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=o4ljZ2mySy7vO+em/sdGdsLYEtDIfdC4SmMPMrj2sk0PSxa8hElooekSPL+pwdvn3
	 onki9A+vV+58k11j5p7nhu1uDNkD12tIIA3+zEWcEAu7V7c/ZZhkuC+Bi9v12Vkuip
	 qcyUgtMXVxxfWTv+auLbOAi//DFrUJPu6ZmzATgs=
From: Jia He <justin.he@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: Jia He <justin.he@arm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>,
	Yuan Yao <yaoyuan@linux.alibaba.com>
Subject: [PATCH v5 2/3] KVM: arm64: nv: Inject an SEA when the VNCR walk cannot set the AF
Date: Sat,  5 Dec 2026 10:38:43 +0000
Message-Id: <20261205103844.3405166-3-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261205103844.3405166-1-justin.he@arm.com>
References: <20261205103844.3405166-1-justin.he@arm.com>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

With TCR_EL2.HA set and AF clear, the VNCR stage-1 walk tries to
update the leaf descriptor. If the table is in a read-only memslot,
__kvm_at_swap_desc() returns -EPERM and walk_s1() records an SEA on
the table walk. The VNCR walk uses the EL2&0 regime, so nested stage-2
permissions do not enter into this case.

kvm_handle_vncr_abort() ignores -EPERM and re-enters the guest, which
takes the same abort again. Handle -EPERM and inject the recorded SEA.

On Neoverse-N2 the unpatched case took about 1.3 million exits in five
seconds. With the fix the guest received a level-3 table-walk SEA.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-230439@kernel.org/
Fixes: bff8aa213dee ("KVM: arm64: Implement HW access flag management in stage-1 SW PTW")
Reviewed-by: Yuan Yao <yaoyuan@linux.alibaba.com>
Signed-off-by: Jia He <justin.he@arm.com>
---
 arch/arm64/kvm/nested.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
index ff78d2784db5..867bcdd69382 100644
--- a/arch/arm64/kvm/nested.c
+++ b/arch/arm64/kvm/nested.c
@@ -1718,6 +1718,7 @@ int kvm_handle_vncr_abort(struct kvm_vcpu *vcpu)
 	case -EINVAL:
 	case -ENOENT:
 	case -EACCES:
+	case -EPERM:
 		/*
 		 * Translation failed, inject the corresponding
 		 * exception back to EL2.
-- 
2.34.1

