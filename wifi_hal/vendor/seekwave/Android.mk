# http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

LOCAL_PATH := hardware/seekwave/wlan/wifi_hal/

# Make the HAL library
# ============================================================
include $(CLEAR_VARS)

LOCAL_CFLAGS := -Wall \
		-Werror \
		-Wno-format \
		-Wno-reorder \
		-Wno-unused-function \
		-Wno-unused-parameter \
		-Wno-unused-private-field \
		-Wno-unused-variable \
		-Wno-unused-parameter

LOCAL_C_INCLUDES := \
		external/libnl/include \
		$(call include-path-for, libhardware_legacy)/hardware_legacy \
		external/wpa_supplicant_8/src/drivers \
		external/boringssl/include \
		external/boringssl/src/crypto/digest \
		external/boringssl/src/crypto/evp/

LOCAL_HEADER_LIBRARIES := libutils_headers liblog_headers

LOCAL_SHARED_LIBRARIES := \
		librkwifi-ctrl \
		libcrypto \
		libnl \
		libutils \
		libcutils \
		liblog

LOCAL_SRC_FILES :=                   \
		main.cpp             \
		wifi_command.cpp

LOCAL_MODULE := libwifi-hal-skw
LOCAL_PROPRIETARY_MODULE := true

include $(BUILD_SHARED_LIBRARY)
