Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796559970;
	b=xAC3VRqabhvS1rkuUh8Q4+AXez4n1nfZB0I1rxwO/j7gi+kTCB4xKygbNgYGHoG2Os/3
	 Eno8Q3andqIQGBrIHyVsrebQzhFRlummh45T2JzXH+F62Q55Q2AUAeVZe32vvpZgM7MPe
	 VprimU9YbSttCCj1AtjhCz1hBefyJqWX24e5Ygerf3+KfK3b5HLl35MZaoQy3riwRJv2t
	 nr2E3XMUihEdYQaWCM7bERk7+puI/x4Pt9JNM3fs1iQGsOuX/9bvdM5JuQ7m+Lw5oFqNI
	 MUJs8n62kMTsVeBH03Q4K4Ez8pBdFIH2qMOw7z3xoKTgxYAvyQ/vqEKs/cD5VGkaDJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796559970;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-SA-Exim-Connect-IP:X-SA-Exim-Rcpt-To:
	 X-SA-Exim-Mail-From:X-SA-Exim-Scanned;
	bh=SJUqbV5DArTOekg79H10P4BpTnzVLd6amw7q7LbJSEg=;
	b=wL6axu9JGcXCStjIsu6aVOdkWcz+MD41yQeYagdoNfDaeIuR+/9+r0jUb34J3jkuvhr7
	 NYdMDPR9bBCQuGrkP8F0OevLC0/F0+8wvKLV5KeQt8NebGNB8P6J3eQ1bKHAkpK0FTl4V
	 s4aej0iJJeLYHNgQFG6NoWxJfGZFiF/xB8NqxI56gXCy2ZTlVMipIzQLJsxMX8gDqIpvw
	 SIWdr9tLj9qFigBqxCEp34dUo3FiwLDr7nxnBUeqP5H7oj0tGbpC6REGUc3GvmyzZ9oGG
	 YgG4EQWyJatK0TMWMx/2U9YbG+lJrBY829pMW8MOMR2rLcN1lh6du06Che1SQShRyjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i+PKcfgK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68D50606A322;
	Sun,  6 Dec 2026 12:26:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i+PKcfgK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41EAB1F0093B;
	Sun,  6 Dec 2026 12:26:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796559970;
	bh=SJUqbV5DArTOekg79H10P4BpTnzVLd6amw7q7LbJSEg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i+PKcfgKqmp+37aGSySlO7TWgTV73Lj7YKmqeWyFg7igWoBPodng99QVPu+I2YOOj
	 0DeA8uhBhP3yhp3Kona4R+a7w+3YHcuroI9e0YfKjOe8uCSwgPUs6UHgArQ2PP50Ev
	 bgJrWIuMIPcywP6muM0tPZhMkCXkw9bED9Go1kYXgJeZX+oaBWkDCEHhncggAwp5Po
	 LIKzMGPSgzNmmjejD9OelntO+kZe5FUH6uVhwjLQbpOu4kXSDWbD6Yur4P8uCEV/Bq
	 LCbVKcHXrckMHf27SxOE5IoXadY/7lKSq0deNH5A9IprroktrOCSTZl6X0L/T93mtz
	 L7oKQvxEhc0Eg==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xaBJg-00000007kYW-0K10;
	Sun, 06 Dec 2026 12:26:08 +0000
From: Marc Zyngier <maz@kernel.org>
To: Leo Yan <leo.yan@arm.com>,
	Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Colton Lewis <coltonlewis@google.com>,
	James Clark <james.clark@linaro.org>
Cc: linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH] KVM: arm64: selftests: Pin vpmu_counter_access to one CPU
Date: Sun,  6 Dec 2026 12:26:03 +0000
Message-ID: <179655995034.1548505.4202642118016071567.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261125-james-kvm-pin-pmu-test-v1-1-c3ce989233fb@linaro.org>
References: <20261125-james-kvm-pin-pmu-test-v1-1-c3ce989233fb@linaro.org>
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
Content-Transfer-Encoding: 8bit
X-SA-Exim-Connect-IP: 185.219.108.64
X-SA-Exim-Rcpt-To: leo.yan@arm.com, oupton@kernel.org, fuad.tabba@linux.dev, joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, yuzenghui@huawei.com, pbonzini@redhat.com, seanjc@google.com, shuah@kernel.org, coltonlewis@google.com, james.clark@linaro.org, linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-kselftest@vger.kernel.org
X-SA-Exim-Mail-From: maz@kernel.org
X-SA-Exim-Scanned: No (on disco-boy.misterjones.org); SAEximRunCond expanded to false

On Wed, 25 Nov 2026 15:36:03 +0000, James Clark wrote:
> The vpmu_counter_access test reads the maximum PMCR_EL0.N from one VM
> and then creates new VMs for each number of counters up to that limit.
> If the test migrates between CPU types the limit may not be valid for
> the new VM which causes:
> 
>   ==== Test Assertion Failure ====
>     arm64/vpmu_counter_access.c:483: !ret
>     pid=9165 tid=9165 errno=22 - Invalid argument
>   ...
>     KVM_SET_DEVICE_ATTR failed, rc: -1 errno: 22 (Invalid argument)
> 
> [...]

Applied to fixes, thanks!

[1/1] KVM: arm64: selftests: Pin vpmu_counter_access to one CPU
      commit: 2d81a318a2b6862cd9901f05c24d199e906d9487

Cheers,

	M.
-- 
Without deviation from the norm, progress is not possible.


